From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nixos-vars: Attempt to make the test pass within the Nix sandbox
Date: Wed, 29 Jul 2026 18:51:44 +0000
Message-ID: <547171.patch.252c74a2af4a@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/252c74a2af4ab7eb3103631c4ece43cf17b1974a
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../by-name/ni/nixos-vars/example/default.nix |  4 +-
 .../ni/nixos-vars/nix_vars/nix/jsonify.nix    |  3 +-
 .../tests/basic-generators/config/backend.nix | 12 ++--
 .../tests/basic-generators/config/config1.nix | 15 +++--
 .../tests/basic-generators/config/config2.nix |  8 ++-
 .../tests/basic-generators/test.nix           | 63 ++++++++++++-------
 6 files changed, 65 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 15987fc3b95c..26657cb436d0 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -13,6 +13,8 @@ let
   };
 in
 import ../nix_vars/nix/jsonify.nix {
-  inherit config;
+  # inherit config;
+  config = import ./config.nix;
+  pkgsTarget = pkgs;
   pkgsHost = pkgs;
 }
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
index 57ee79a7b975..c62cb5983575 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
@@ -50,7 +50,8 @@ let
           if forced.type or null == "derivation" then
             forced
           else
-            pkgsHost'.writeShellScript "vars-wrapper-script" ''
+            pkgsHost'.writeScript "vars-wrapper-script" ''
+              #!/bin/sh
               exec ${forced} "$@"
             '';
       in
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
index 4ea8b5d54bdc..6f0af8225244 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
@@ -1,14 +1,14 @@
+{ lib, ... }:
 let
   noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
   root = "/tmp/vars-demo";
   mkBackendScript =
     name: text: pkgs:
-    pkgs.lib.getExe (
-      pkgs.writeShellApplication {
-        inherit name text;
-        runtimeInputs = [ pkgs.coreutils ];
-      }
-    );
+    pkgs.writeScript name ''
+      #!/bin/sh
+      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+      ${text}
+    '';
 in
 {
   vars = {
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
index 4757132e88d8..eb2ec081e6b6 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
@@ -1,3 +1,4 @@
+{ lib, ... }:
 {
   imports = [ ./backend.nix ];
   vars = {
@@ -8,8 +9,10 @@
       files.example = { };
       script =
         pkgs:
-        pkgs.writeShellScript "gen-example" ''
-          echo "Hewwo $(${pkgs.coreutils}/bin/cat "$prompts/example")!" > $out/example
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!" > $out/example
         '';
     };
 
@@ -18,9 +21,11 @@
       files.derived = { };
       script =
         pkgs:
-        pkgs.writeShellScript "gen-derived" ''
-          ${pkgs.coreutils}/bin/cat $in/example/example \
-            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived
+        pkgs.writeScript "gen-derived" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          cat $in/example/example \
+             > $out/derived
         '';
     };
   };
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
index 380a6ea7194e..81a9409af07d 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
@@ -9,7 +9,8 @@
       files.example = { };
       script =
         pkgs:
-        pkgs.writeShellScript "gen-example" ''
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
           echo "Hewwo $(${pkgs.coreutils}/bin/cat "$prompts/example")!!" > $out/example
         '';
     };
@@ -19,9 +20,10 @@
       files.derived2 = { };
       script =
         pkgs:
-        pkgs.writeShellScript "gen-derived" ''
+        pkgs.writeScript "gen-derived" ''
+          #!/bin/sh
           ${pkgs.coreutils}/bin/cat $in/example/example \
-            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived2
+             > $out/derived2
         '';
     };
   };
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index 0f8f926d8d06..4270323a7f5b 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -1,34 +1,49 @@
 let
   sources = import ../../npins;
-  pkgs = import sources.nixpkgs { };
-  nix-vars = pkgs.python314Packages.callPackage ../../nix-vars.nix { };
+  pkgs' = import sources.nixpkgs { };
+  nix-vars = pkgs: pkgs.python314Packages.callPackage ../../nix-vars.nix { };
 in
 
-pkgs.testers.runNixOSTest {
+pkgs'.testers.runNixOSTest {
   name = "basic-generators";
 
-  nodes.machine = {
-    nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
-    environment.systemPackages = [
-      nix-vars
-      pkgs.coreutils
-    ];
-    environment.etc."nixos".source = ./config;
-    nix.settings.experimental-features = [
-      "nix-command"
-      "flakes"
-    ];
-
-    system.extraDependencies = [
-      (pkgs.closureInfo {
-        rootPaths = [
-          pkgs.coreutils
-          pkgs.python3
-          pkgs.cowsay
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
+      environment.systemPackages = [ (nix-vars pkgs) ];
+      environment.etc."nixos".source = ./config;
+      nix.settings.experimental-features = [
+        "nix-command"
+        "flakes"
+      ];
+
+      system.extraDependencies =
+        # TODO: abstract this away in a helper function that can be reused by
+        # all the tests
+        let
+          j = import ../../nix_vars/nix/jsonify.nix {
+            config = ./config/config1.nix;
+            pkgsHost = pkgs;
+            pkgsTarget = pkgs;
+          };
+        in
+        [
+          (pkgs.closureInfo {
+            rootPaths = [
+              (j.generatorBackends.example.list)
+              (j.generatorBackends.example.delete)
+              (j.generatorBackends.example.get)
+              (j.generatorBackends.example.set)
+              (j.generatorBackends.example.exists)
+              (j.generatorBackends.example.fixup)
+              (j.generators.example.script)
+              (j.generators.derived.script)
+              (j.promptBackends.example.script)
+            ];
+          })
         ];
-      })
-    ];
-  };
+    };
 
   testScript = ''
     machine.wait_for_unit("default.target")
