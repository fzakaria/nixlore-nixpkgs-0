From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] nixos-vars: Abstract away the closure computation used by the tests
Date: Wed, 29 Jul 2026 18:51:47 +0000
Message-ID: <547171.patch.7081aaa9054a@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/7081aaa9054ac60956427b5d3063868af986c250
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../tests/basic-generators/test.nix           | 35 ++++++-------------
 .../nixos-vars/tests/collect-vars-scripts.nix | 32 +++++++++++++++++
 2 files changed, 42 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index 4270323a7f5b..2e2489e9eaa5 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -18,31 +18,16 @@ pkgs'.testers.runNixOSTest {
         "flakes"
       ];
 
-      system.extraDependencies =
-        # TODO: abstract this away in a helper function that can be reused by
-        # all the tests
-        let
-          j = import ../../nix_vars/nix/jsonify.nix {
-            config = ./config/config1.nix;
-            pkgsHost = pkgs;
-            pkgsTarget = pkgs;
-          };
-        in
-        [
-          (pkgs.closureInfo {
-            rootPaths = [
-              (j.generatorBackends.example.list)
-              (j.generatorBackends.example.delete)
-              (j.generatorBackends.example.get)
-              (j.generatorBackends.example.set)
-              (j.generatorBackends.example.exists)
-              (j.generatorBackends.example.fixup)
-              (j.generators.example.script)
-              (j.generators.derived.script)
-              (j.promptBackends.example.script)
-            ];
-          })
-        ];
+      system.extraDependencies = [
+        (import ../collect-vars-scripts.nix {
+          inherit pkgs;
+          config = ./config/config1.nix;
+        })
+        (import ../collect-vars-scripts.nix {
+          inherit pkgs;
+          config = ./config/config2.nix;
+        })
+      ];
     };
 
   testScript = ''
diff --git a/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix b/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix
new file mode 100644
index 000000000000..439825756399
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix
@@ -0,0 +1,32 @@
+# The vars CLI needs to call Nix at runtime. This would usually fail inside a
+# NixOS test, as the VM has no network access.
+#
+# This module takes a NixOS configuration, collects every vars-related
+# derivation, and returns their combined closures. Said closure can later be
+# added to `system.extraDependencies`.
+{ pkgs, config }:
+let
+  inherit (pkgs) lib;
+  evaluated = import ../nix_vars/nix/jsonify.nix {
+    inherit config;
+    pkgsHost = pkgs;
+    pkgsTarget = pkgs;
+  };
+  derivations = [
+    (lib.mapAttrsToList (_: x: [
+      x.delete
+      x.deploy
+      x.deployLocal
+      x.exists
+      x.fixup
+      x.get
+      x.list
+      x.set
+    ]) evaluated.generatorBackends)
+    (lib.mapAttrsToList (_: x: x.script) evaluated.promptBackends)
+    (lib.mapAttrsToList (_: x: x.script) evaluated.generators)
+  ];
+in
+pkgs.closureInfo {
+  rootPaths = lib.lists.filter (x: x != null) (lib.lists.flatten derivations);
+}
