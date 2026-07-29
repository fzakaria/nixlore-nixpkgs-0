From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nixos-vars: Add test for local deployment
Date: Wed, 29 Jul 2026 18:51:49 +0000
Message-ID: <547171.patch.a29852b94f7c@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/a29852b94f7c93c64478c5baf88fce279ba1048c
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/default.nix        |  3 +-
 pkgs/by-name/ni/nixos-vars/nix-vars.nix       | 28 ----------
 pkgs/by-name/ni/nixos-vars/package.nix        | 28 ++++++++++
 .../tests/basic-generators/config/backend.nix | 53 +++++++++++++++----
 .../tests/basic-generators/test.nix           |  9 +++-
 5 files changed, 81 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/nix-vars.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/package.nix

diff --git a/pkgs/by-name/ni/nixos-vars/default.nix b/pkgs/by-name/ni/nixos-vars/default.nix
index 4b97d5b14dd7..230241230215 100644
--- a/pkgs/by-name/ni/nixos-vars/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/default.nix
@@ -1,5 +1,6 @@
+# This file is here for development. It will be removed eventually...
 let
   sources = import ./npins;
   pkgs = import sources.nixpkgs { };
 in
-pkgs.python314Packages.callPackage ./nix-vars.nix { }
+pkgs.python314Packages.callPackage ./package.nix { }
diff --git a/pkgs/by-name/ni/nixos-vars/nix-vars.nix b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
deleted file mode 100644
index 83548f691051..000000000000
--- a/pkgs/by-name/ni/nixos-vars/nix-vars.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  setuptools,
-  makeWrapper,
-  bubblewrap,
-}:
-
-buildPythonApplication {
-  name = "nix-vars";
-  format = "pyproject";
-  nativeBuildInputs = [
-    setuptools
-    makeWrapper
-  ];
-  src = lib.fileset.toSource {
-    root = ./.;
-    fileset = lib.fileset.unions [
-      ./nix_vars
-      ./pyproject.toml
-    ];
-  };
-
-  postFixup = ''
-    wrapProgram $out/bin/nix-vars \
-      --prefix PATH : ${bubblewrap}/bin
-  '';
-}
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
new file mode 100644
index 000000000000..83548f691051
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonApplication,
+  setuptools,
+  makeWrapper,
+  bubblewrap,
+}:
+
+buildPythonApplication {
+  name = "nix-vars";
+  format = "pyproject";
+  nativeBuildInputs = [
+    setuptools
+    makeWrapper
+  ];
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [
+      ./nix_vars
+      ./pyproject.toml
+    ];
+  };
+
+  postFixup = ''
+    wrapProgram $out/bin/nix-vars \
+      --prefix PATH : ${bubblewrap}/bin
+  '';
+}
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
index 6f0af8225244..a582ad0479a4 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
@@ -1,7 +1,8 @@
 { lib, ... }:
 let
   noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
-  root = "/tmp/vars-demo";
+  rootHost = "/tmp/vars-demo";
+  rootTarget = "/tmp/vars-demo"; # Absolute in the context of the target system!
   mkBackendScript =
     name: text: pkgs:
     pkgs.writeScript name ''
@@ -24,24 +25,24 @@ in
     generatorBackends.example = {
       get = mkBackendScript "get" ''
         out=''${out:?} # Make shellcheck happy
-        cat ${root}/generators/"$1"/files/"$2" > "$out"
+        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
       '';
       set = mkBackendScript "set" ''
         in=''${in:?} # Make shellcheck happy
-        mkdir -p ${root}/generators/"$1"/files/
-        cat "$in" > ${root}/generators/"$1"/files/"$2"
+        mkdir -p ${rootHost}/generators/"$1"/files/
+        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
       '';
       exists = mkBackendScript "exists" ''
-        if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
+        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
           exit 42
         fi
       '';
       delete = mkBackendScript "delete" ''
-        rm -rf ${root}/generators/"$1"/files/"$2"
+        rm -rf ${rootHost}/generators/"$1"/files/"$2"
       '';
       list = mkBackendScript "list" ''
-        if [[ -d "${root}/generators" ]]; then
-          for generator in "${root}/generators"/*; do
+        if [[ -d "${rootHost}/generators" ]]; then
+          for generator in "${rootHost}/generators"/*; do
             [[ -d "$generator" ]] || continue
             files="$generator/files"
             [[ -d "$files" ]] || continue
@@ -53,8 +54,40 @@ in
         fi
       '';
 
-      deploy = noop;
-      fixup = noop; # This one's optional, but I wanted to make sure that works
+      fixup = noop;
+
+      deploy = mkBackendScript "deploy" ''
+        echo "Not implemented :(" 1>&2 
+        exit 1
+      '';
+
+      deployLocal = mkBackendScript "deployLocal" ''
+        if [[ ! -d "$1" ]]; then
+          echo "System root not found" 1>&2 
+          exit 1
+        fi
+
+        rm -rf "$1/${rootTarget}"
+        if [[ -d "${rootHost}/generators" ]]; then
+          for generator in "${rootHost}/generators"/*; do
+            [[ -d "$generator" ]] || continue
+            files="$generator/files"
+            [[ -d "$files" ]] || continue
+            for file in "$files"/*; do
+              [[ -e "$file" ]] || continue
+              dir="$1/${rootTarget}/$(basename "$generator")"
+              mkdir -p "$dir"
+              cp "$file" "$dir/$(basename "$file")"
+            done
+          done
+        fi
+      '';
+
+      fileModule =
+        { generator, name, ... }:
+        {
+          path = "${rootTarget}/${generator.name}/${name}";
+        };
     };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index 2e2489e9eaa5..f6bebc4a26a9 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -1,7 +1,7 @@
 let
   sources = import ../../npins;
   pkgs' = import sources.nixpkgs { };
-  nix-vars = pkgs: pkgs.python314Packages.callPackage ../../nix-vars.nix { };
+  nix-vars = pkgs: pkgs.python314Packages.callPackage ../../package.nix { };
 in
 
 pkgs'.testers.runNixOSTest {
@@ -51,5 +51,12 @@ pkgs'.testers.runNixOSTest {
     t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
     t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
     t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
+
+    machine.succeed("mkdir /tmp/system")
+    machine.succeed("nix-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
+    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
+
+    # We haven't yet implemented this!
+    machine.fail("nix-vars deploy -f /etc/nixos/config2.nix")
   '';
 }
