From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] nixos-vars: Update test for the meeting
Date: Wed, 29 Jul 2026 18:51:41 +0000
Message-ID: <547171.patch.d9e3cfe15645@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/d9e3cfe15645795490258da2a17e9a0b107e2bb4
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../tests/basic-generators/config/backend.nix | 33 ++++++++++++-------
 .../tests/basic-generators/config/config1.nix |  5 ++-
 .../tests/basic-generators/config/config2.nix |  5 ++-
 .../tests/basic-generators/test.nix           | 21 ++++++------
 4 files changed, 40 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
index 233f31e32df7..4ea8b5d54bdc 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
@@ -12,6 +12,14 @@ let
 in
 {
   vars = {
+    defaultPromptBackend = "example";
+
+    # Non-interactive backend
+    promptBackends.example.script = mkBackendScript "prompt" ''
+      out=''${out:?} # Make shellcheck happy
+      echo -n "placeholder" > "$out"
+    '';
+
     defaultGeneratorBackend = "example";
     generatorBackends.example = {
       get = mkBackendScript "get" ''
@@ -31,18 +39,19 @@ in
       delete = mkBackendScript "delete" ''
         rm -rf ${root}/generators/"$1"/files/"$2"
       '';
-
-      # This example showcases that scripts can be written in any language
-      list =
-        pkgs:
-        pkgs.writers.writePython3 "list" { } ''
-          from pathlib import Path
-          base = Path("${root}/generators")
-          if base.exists():
-              for generator in base.iterdir():
-                  for file in (generator / "files").iterdir():
-                      print(f"{generator.name} {file.name}")
-        '';
+      list = mkBackendScript "list" ''
+        if [[ -d "${root}/generators" ]]; then
+          for generator in "${root}/generators"/*; do
+            [[ -d "$generator" ]] || continue
+            files="$generator/files"
+            [[ -d "$files" ]] || continue
+            for file in "$files"/*; do
+              [[ -e "$file" ]] || continue
+              echo "$(basename "$generator") $(basename "$file")"
+            done
+          done
+        fi
+      '';
 
       deploy = noop;
       fixup = noop; # This one's optional, but I wanted to make sure that works
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
index 0b866ac00d67..4757132e88d8 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
@@ -1,12 +1,15 @@
 {
   imports = [ ./backend.nix ];
   vars = {
+    prompts.example.description = "Your name";
+
     generators.example = {
+      prompts = [ "example" ];
       files.example = { };
       script =
         pkgs:
         pkgs.writeShellScript "gen-example" ''
-          echo "Hewwo!" > $out/example
+          echo "Hewwo $(${pkgs.coreutils}/bin/cat "$prompts/example")!" > $out/example
         '';
     };
 
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
index a04469a33fe1..380a6ea7194e 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
@@ -2,12 +2,15 @@
   imports = [ ./backend.nix ];
 
   vars = {
+    prompts.example.description = "Your name";
+
     generators.example = {
+      prompts = [ "example" ];
       files.example = { };
       script =
         pkgs:
         pkgs.writeShellScript "gen-example" ''
-          echo "Hewwo!" > $out/example
+          echo "Hewwo $(${pkgs.coreutils}/bin/cat "$prompts/example")!!" > $out/example
         '';
     };
 
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index 70f42a5c1b3e..ef43810cabd6 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -1,7 +1,7 @@
 let
   sources = import ../../npins;
   pkgs = import sources.nixpkgs { };
-  nix-vars = pkgs.python3Packages.callPackage ../../nix-vars.nix { };
+  nix-vars = pkgs.python314Packages.callPackage ../../nix-vars.nix { };
 in
 
 pkgs.testers.runNixOSTest {
@@ -9,7 +9,10 @@ pkgs.testers.runNixOSTest {
 
   nodes.machine = {
     nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
-    environment.systemPackages = [ nix-vars ];
+    environment.systemPackages = [
+      nix-vars
+      pkgs.coreutils
+    ];
     environment.etc."nixos".source = ./config;
     nix.settings.experimental-features = [
       "nix-command"
@@ -17,8 +20,6 @@ pkgs.testers.runNixOSTest {
     ];
 
     system.extraDependencies = [
-      pkgs.python314
-      pkgs.cowsay
       pkgs.coreutils
     ];
   };
@@ -28,21 +29,21 @@ pkgs.testers.runNixOSTest {
     # We ensure this works even if there's nothing there to garbage collect
     machine.succeed("nix-vars collect-garbage -f /etc/nixos/config1.nix")
     machine.succeed("nix-vars generate -f /etc/nixos/config1.nix")
-    t.assertEqual("Hewwo!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
-    t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
+    t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
 
     machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix")
     machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
 
     machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
-    t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
+    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
 
     # Should be a no-op
     machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
 
     # "derived" depends on "example"
-    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g derived"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g example"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars regenerate -f /etc/nixos/config2.nix -g example -g derived"))
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
   '';
 }
