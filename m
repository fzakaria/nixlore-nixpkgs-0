From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: add all meta-test
Date: Wed, 06 Aug 2025 17:04:18 +0000
Message-ID: <431498.patch.3d304d9b42aa@nixpkgs.nixlore.dev>
In-Reply-To: <431498@nixpkgs.nixlore.dev>
References: <431498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431498/commits/3d304d9b42aae1970d160e1fdc1ed21b493d04a5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/default.nix | 76 +++++++++++++++++++++++++------------
 1 file changed, 52 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
index 8d4203c1fb79..a0e545188c86 100644
--- a/nixos/tests/k3s/default.nix
+++ b/nixos/tests/k3s/default.nix
@@ -7,28 +7,56 @@ let
   allK3s = lib.filterAttrs (
     n: _: lib.strings.hasPrefix "k3s_" n && (builtins.tryEval pkgs.${n}).success
   ) pkgs;
+
+  tests =
+    (selfTests: {
+      all = lib.mapAttrs (
+        _: k3s:
+        let
+          k3sKeyVersion = "k3s_" + (lib.versions.major k3s.version) + "_" + (lib.versions.minor k3s.version);
+        in
+        pkgs.buildEnv {
+          name = "k3s-${k3s.version}-tests-all";
+          paths =
+            let
+              selfTestsExceptAll = builtins.removeAttrs selfTests [ "all" ];
+              getAttrsKeysAsList =
+                attrs: builtins.map (item: selfTests.${item}.${k3sKeyVersion}) (builtins.attrNames attrs);
+            in
+            getAttrsKeysAsList selfTestsExceptAll;
+        }
+      ) allK3s;
+
+      airgap-images = lib.mapAttrs (
+        _: k3s: import ./airgap-images.nix { inherit system pkgs k3s; }
+      ) allK3s;
+
+      auto-deploy = lib.mapAttrs (_: k3s: import ./auto-deploy.nix { inherit system pkgs k3s; }) allK3s;
+
+      auto-deploy-charts = lib.mapAttrs (
+        _: k3s: import ./auto-deploy-charts.nix { inherit system pkgs k3s; }
+      ) allK3s;
+
+      containerd-config = lib.mapAttrs (
+        _: k3s: import ./containerd-config.nix { inherit system pkgs k3s; }
+      ) allK3s;
+
+      etcd = lib.mapAttrs (
+        _: k3s:
+        import ./etcd.nix {
+          inherit system pkgs k3s;
+          inherit (pkgs) etcd;
+        }
+      ) allK3s;
+
+      kubelet-config = lib.mapAttrs (
+        _: k3s: import ./kubelet-config.nix { inherit system pkgs k3s; }
+      ) allK3s;
+
+      multi-node = lib.mapAttrs (_: k3s: import ./multi-node.nix { inherit system pkgs k3s; }) allK3s;
+
+      single-node = lib.mapAttrs (_: k3s: import ./single-node.nix { inherit system pkgs k3s; }) allK3s;
+    })
+      tests;
 in
-{
-  airgap-images = lib.mapAttrs (
-    _: k3s: import ./airgap-images.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  auto-deploy = lib.mapAttrs (_: k3s: import ./auto-deploy.nix { inherit system pkgs k3s; }) allK3s;
-  auto-deploy-charts = lib.mapAttrs (
-    _: k3s: import ./auto-deploy-charts.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  containerd-config = lib.mapAttrs (
-    _: k3s: import ./containerd-config.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  etcd = lib.mapAttrs (
-    _: k3s:
-    import ./etcd.nix {
-      inherit system pkgs k3s;
-      inherit (pkgs) etcd;
-    }
-  ) allK3s;
-  kubelet-config = lib.mapAttrs (
-    _: k3s: import ./kubelet-config.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  multi-node = lib.mapAttrs (_: k3s: import ./multi-node.nix { inherit system pkgs k3s; }) allK3s;
-  single-node = lib.mapAttrs (_: k3s: import ./single-node.nix { inherit system pkgs k3s; }) allK3s;
-}
+tests
