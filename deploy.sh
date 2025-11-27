#!/bin/bash

# Script para desplegar el service account con permisos en Kubernetes

echo "Creando ServiceAccount, Role y RoleBinding..."
kubectl apply -f service-account.yaml
kubectl apply -f role.yaml
kubectl apply -f role-binding.yaml

echo "Creando ClusterRole y ClusterRoleBinding..."
kubectl apply -f cluster-role.yaml
kubectl apply -f cluster-role-binding.yaml

echo "Obteniendo el token del service account..."
TOKEN=$(kubectl -n susana create token susana-viewer)

echo ""
echo "===== Service Account creado exitosamente ====="
echo "ServiceAccount: susana-viewer"
echo "Namespace: susana"
echo ""
echo "Token:"
echo "$TOKEN"
echo ""
echo "Para usar este token, configúralo en tu kubeconfig o variable de entorno."
