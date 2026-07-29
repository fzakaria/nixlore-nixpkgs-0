From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] nixos-vars: Remove {shell,default}.nix
Date: Wed, 29 Jul 2026 18:52:04 +0000
Message-ID: <547171.patch.a6746cd288ee@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/a6746cd288eef22440bc53fb58c0050c25b8cba0
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell is now part of package.nix
---
 pkgs/by-name/ni/nixos-vars/default.nix      |  5 -----
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py |  2 +-
 pkgs/by-name/ni/nixos-vars/package.nix      | 20 ++++++++++++++++----
 pkgs/by-name/ni/nixos-vars/shell.nix        | 14 --------------
 4 files changed, 17 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/default.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/shell.nix

diff --git a/pkgs/by-name/ni/nixos-vars/default.nix b/pkgs/by-name/ni/nixos-vars/default.nix
deleted file mode 100644
index 6fdbb63010f9..000000000000
--- a/pkgs/by-name/ni/nixos-vars/default.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-# This file is here for development. It will be removed eventually...
-let
-  pkgs = import ../../../.. { };
-in
-pkgs.python314Packages.callPackage ./package.nix { }
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 1fcd2b2b5c37..7e35c381e079 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -299,7 +299,7 @@ def fixup_all(args: VarsArgs, config: VarsConfig):
 		generator = config.generators[gen_name]
 
 		if config.generatorBackends[generator.backend].fixup:
-			print(f"- '{gen_name}' ({len(generator.files)} files)")
+			print(f"- '{gen_name}' ({len(generator.files)} file(s))")
 		else:
 			print(f"- Skipping '{gen_name}' (no fixup script)")
 			continue
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 83548f691051..99a8780bf502 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -1,16 +1,19 @@
 {
   lib,
-  buildPythonApplication,
-  setuptools,
+  mkShell,
+  python3,
+  python3Packages,
+  ruff,
+  age,
   makeWrapper,
   bubblewrap,
 }:
 
-buildPythonApplication {
+python3Packages.buildPythonApplication {
   name = "nix-vars";
   format = "pyproject";
   nativeBuildInputs = [
-    setuptools
+    python3Packages.setuptools
     makeWrapper
   ];
   src = lib.fileset.toSource {
@@ -25,4 +28,13 @@ buildPythonApplication {
     wrapProgram $out/bin/nix-vars \
       --prefix PATH : ${bubblewrap}/bin
   '';
+
+  passthru.devShell = mkShell {
+    packages = [
+      python3
+      bubblewrap
+      ruff # Formatter
+      age # Here to ease playing with the age backend
+    ];
+  };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/shell.nix b/pkgs/by-name/ni/nixos-vars/shell.nix
deleted file mode 100644
index 5a84e2ab57fe..000000000000
--- a/pkgs/by-name/ni/nixos-vars/shell.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-let
-  nixpkgs = import ../../../.. { };
-in
-{
-  pkgs ? nixpkgs,
-}:
-pkgs.mkShell {
-  packages = [
-    pkgs.python314
-    pkgs.bubblewrap
-    pkgs.ruff # Formatter
-    pkgs.age # Here to ease playing with the age backend
-  ];
-}
