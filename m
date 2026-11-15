From: "Danilo Cianfrone" <6481571+iitsdani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: document 1.36+ MutatingAdmissionPolicy for Longhorn on NixOS
Date: Sun, 15 Nov 2026 10:39:05 +0000
Message-ID: <588543.patch.1dbb2b71d595@nixpkgs.nixlore.dev>
In-Reply-To: <588543@nixpkgs.nixlore.dev>
References: <588543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588543/commits/1dbb2b71d595fb3b88b519c295601a9e76b530a0
X-GitHub-Login: iitsdani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added Kubernetes 1.36+ Mutating Admission Policy and Kyverno Policy for Longhorn container configuration on NixOS.
---
 .../cluster/k3s/docs/examples/STORAGE.md      | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 02d4617c8aee..474f61e48880 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -20,6 +20,66 @@ The Longhorn container has trouble with the NixOS path. Solution is to override
 PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
 ```
 
+**Kubernetes 1.36+ Mutating Admission Policy for Fixing Longhorn Container for NixOS**
+
+```yaml
+---
+apiVersion: v1
+kind: ConfigMap
+metadata:
+  name: longhorn-nixos-path
+  namespace: longhorn-system
+data:
+  PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
+---
+apiVersion: admissionregistration.k8s.io/v1
+kind: MutatingAdmissionPolicy
+metadata:
+  name: longhorn-add-nixos-path
+spec:
+  failurePolicy: Fail
+  reinvocationPolicy: IfNeeded
+  matchConstraints:
+    resourceRules:
+      - apiGroups: [""]
+        apiVersions: ["v1"]
+        operations: ["CREATE"]
+        resources: ["pods"]
+  mutations:
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: >-
+          object.spec.containers
+            .filter(c, !has(c.envFrom) || !c.envFrom.exists(e, has(e.configMapRef) && e.configMapRef.name == 'longhorn-nixos-path' && (!has(e.prefix) || e.prefix == '')))
+            .map(c, JSONPatch{
+              op: 'add',
+              path: '/spec/containers/' + string(object.spec.containers.indexOf(c)) + '/envFrom',
+              value: (has(c.envFrom) ? c.envFrom : []) + [Object.spec.containers.envFrom{
+                configMapRef: Object.spec.containers.envFrom.configMapRef{name: 'longhorn-nixos-path'}
+              }]
+            })
+          + (has(object.spec.initContainers) ? object.spec.initContainers
+            .filter(c, !has(c.envFrom) || !c.envFrom.exists(e, has(e.configMapRef) && e.configMapRef.name == 'longhorn-nixos-path' && (!has(e.prefix) || e.prefix == '')))
+            .map(c, JSONPatch{
+              op: 'add',
+              path: '/spec/initContainers/' + string(object.spec.initContainers.indexOf(c)) + '/envFrom',
+              value: (has(c.envFrom) ? c.envFrom : []) + [Object.spec.initContainers.envFrom{
+                configMapRef: Object.spec.initContainers.envFrom.configMapRef{name: 'longhorn-nixos-path'}
+              }]
+            }) : [])
+---
+apiVersion: admissionregistration.k8s.io/v1
+kind: MutatingAdmissionPolicyBinding
+metadata:
+  name: longhorn-add-nixos-path
+spec:
+  policyName: longhorn-add-nixos-path
+  matchResources:
+    namespaceSelector:
+      matchLabels:
+        kubernetes.io/metadata.name: longhorn-system
+```
+
 **Kyverno Policy for Fixing Longhorn Container for NixOS**
 
 ```
