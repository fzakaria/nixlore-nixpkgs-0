From: "foegra" <github@edvard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k3s: replace removed Longhorn Kyverno example with CEL policies
Date: Thu, 03 Dec 2026 21:59:32 +0000
Message-ID: <597227.patch.89eb4b38d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <597227@nixpkgs.nixlore.dev>
References: <597227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597227/commits/89eb4b38d6b766ebcea50ca53e29732a7a43aff0
X-GitHub-Login: foegra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/docs/examples/STORAGE.md      | 148 ++++++++++++++----
 1 file changed, 115 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 02d4617c8aee..603934f54bfa 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -22,6 +22,18 @@ PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/run/wrappers
 
 **Kyverno Policy for Fixing Longhorn Container for NixOS**
 
+Kyverno 1.20 removed the legacy `kyverno.io/v1` policy engine, so the `ClusterPolicy` that used
+to be documented here no longer enforces anything. The CEL-based `MutatingPolicy` replacement
+needs care: a policy whose `matchConstraints` are exactly `v1/pods` has autogen enabled by
+default, and autogen rewrites `applyConfiguration` expressions but **not** `jsonPatch`
+expressions ([kyverno#18518](https://github.com/kyverno/kyverno/issues/18518)). The generated
+rule for Jobs/Deployments then evaluates `object.spec.containers` against a controller object,
+fails with `no such key: containers`, and - because `failurePolicy` defaults to `Fail` - denies
+it. Longhorn's nightly backup runs as a Job, so this silently stops backups.
+
+Hence two policies: one for Pods with autogen explicitly disabled, one for Jobs against the
+pod-template path, both failing open.
+
 ```
 ---
 apiVersion: v1
@@ -32,42 +44,112 @@ metadata:
 data:
   PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
 ---
-apiVersion: kyverno.io/v1
-kind: ClusterPolicy
+apiVersion: policies.kyverno.io/v1
+kind: MutatingPolicy
 metadata:
-  name: longhorn-add-nixos-path
-  annotations:
-    policies.kyverno.io/title: Add Environment Variables from ConfigMap
-    policies.kyverno.io/subject: Pod
-    policies.kyverno.io/category: Other
-    policies.kyverno.io/description: >-
-      Longhorn invokes executables on the host system, and needs
-      to be aware of the host system's PATH. This modifies all
-      deployments such that the PATH is explicitly set to support
-      NixOS based systems.
+  name: longhorn-nixos-add-env-var
 spec:
-  rules:
-    - name: add-env-vars
-      match:
-        resources:
-          kinds:
-            - Pod
-          namespaces:
-            - longhorn-system
-      mutate:
-        patchStrategicMerge:
-          spec:
-            initContainers:
-              - (name): "*"
-                envFrom:
-                  - configMapRef:
-                      name: longhorn-nixos-path
-            containers:
-              - (name): "*"
-                envFrom:
-                  - configMapRef:
-                      name: longhorn-nixos-path
+  autogen:
+    podControllers:
+      controllers: []      # must stay empty, see kyverno#18518
+  failurePolicy: Ignore    # a best-effort PATH injection must never block a workload
+  matchConstraints:
+    namespaceSelector:
+      matchLabels:
+        kubernetes.io/metadata.name: longhorn-system
+    resourceRules:
+      - apiGroups: [""]
+        apiVersions: ["v1"]
+        operations: ["CREATE"]
+        resources: ["pods"]
+  mutations:
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          object.spec.containers
+            .filter(c, has(c.envFrom) &&
+              !c.envFrom.exists(e, has(e.configMapRef) && e.configMapRef.name == "longhorn-nixos-path"))
+            .map(c, JSONPatch{
+              op: "add",
+              path: "/spec/containers/" + string(object.spec.containers.indexOf(c)) + "/envFrom/-",
+              value: {"configMapRef": {"name": "longhorn-nixos-path"}}
+            })
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          object.spec.containers
+            .filter(c, !has(c.envFrom))
+            .map(c, JSONPatch{
+              op: "add",
+              path: "/spec/containers/" + string(object.spec.containers.indexOf(c)) + "/envFrom",
+              value: [{"configMapRef": {"name": "longhorn-nixos-path"}}]
+            })
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          has(object.spec.initContainers) ?
+            object.spec.initContainers
+              .filter(c, has(c.envFrom) &&
+                !c.envFrom.exists(e, has(e.configMapRef) && e.configMapRef.name == "longhorn-nixos-path"))
+              .map(c, JSONPatch{
+                op: "add",
+                path: "/spec/initContainers/" + string(object.spec.initContainers.indexOf(c)) + "/envFrom/-",
+                value: {"configMapRef": {"name": "longhorn-nixos-path"}}
+              })
+            : []
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          has(object.spec.initContainers) ?
+            object.spec.initContainers
+              .filter(c, !has(c.envFrom))
+              .map(c, JSONPatch{
+                op: "add",
+                path: "/spec/initContainers/" + string(object.spec.initContainers.indexOf(c)) + "/envFrom",
+                value: [{"configMapRef": {"name": "longhorn-nixos-path"}}]
+              })
+            : []
 ---
+# Longhorn's backup/restore work runs as Jobs: same injection, pod-template paths.
+apiVersion: policies.kyverno.io/v1
+kind: MutatingPolicy
+metadata:
+  name: longhorn-nixos-add-env-var-jobs
+spec:
+  failurePolicy: Ignore
+  matchConstraints:
+    namespaceSelector:
+      matchLabels:
+        kubernetes.io/metadata.name: longhorn-system
+    resourceRules:
+      - apiGroups: ["batch"]
+        apiVersions: ["v1"]
+        operations: ["CREATE"]
+        resources: ["jobs"]
+  mutations:
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          object.spec.template.spec.containers
+            .filter(c, has(c.envFrom) &&
+              !c.envFrom.exists(e, has(e.configMapRef) && e.configMapRef.name == "longhorn-nixos-path"))
+            .map(c, JSONPatch{
+              op: "add",
+              path: "/spec/template/spec/containers/" +
+                    string(object.spec.template.spec.containers.indexOf(c)) + "/envFrom/-",
+              value: {"configMapRef": {"name": "longhorn-nixos-path"}}
+            })
+    - patchType: JSONPatch
+      jsonPatch:
+        expression: |
+          object.spec.template.spec.containers
+            .filter(c, !has(c.envFrom))
+            .map(c, JSONPatch{
+              op: "add",
+              path: "/spec/template/spec/containers/" +
+                    string(object.spec.template.spec.containers.indexOf(c)) + "/envFrom",
+              value: [{"configMapRef": {"name": "longhorn-nixos-path"}}]
+            })
 ```
 
 ## NFS
