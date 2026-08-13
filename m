From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: kube-apiserver restarted every 30 minutes
Date: Thu, 13 Aug 2026 20:40:05 +0000
Message-ID: <434442.c5286137014@nixpkgs.nixlore.dev>
In-Reply-To: <434442@nixpkgs.nixlore.dev>
References: <434442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434442#issuecomment-5286137014
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TimQuelch your analysis is correct, but changing `:` to `-` in the CN is likely to cause problems.
That name is what grants a certificate its given username, and by extension its correspondin `ClusterRole` in the RBAC authorization scheme, so both need to match:

> Even though a normal user cannot be added via an API call, any user that presents a valid certificate signed by the cluster's certificate authority (CA) is considered authenticated. In this configuration, **Kubernetes determines the username from the common name field in the 'subject' of the cert** (e.g., "/CN=bob"). From there, the role based access control (RBAC) sub-system would determine whether the user is authorized to perform a specific operation on a resource.
> -- https://kubernetes.io/docs/reference/access-authn-authz/authentication/

_(emphasis mine)_
```console
$ kubectl get clusterrolebinding/system:kube-scheduler -o yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata: ...
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: system:kube-scheduler    <------------
subjects:
- apiGroup: rbac.authorization.k8s.io
  kind: User
  name: system:kube-scheduler    <------------
```
```console
$ kubectl get clusterrole/system:kube-scheduler
NAME
system:kube-scheduler
```
Other references:
- https://kubernetes.io/docs/setup/best-practices/certificates/#configure-certificates-for-user-accounts
- https://kubernetes.io/docs/reference/access-authn-authz/rbac/#core-component-roles
