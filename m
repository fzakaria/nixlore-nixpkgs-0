From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos-rebuild-ng: replace postPatch with a real patch
Date: Fri, 24 Oct 2025 22:23:50 +0000
Message-ID: <455383.patch.25492df8eaba@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/25492df8eaba4436e3865df20af697a00e7a9e92
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little strange to patch something that's in Nixpkgs, but it works great.
---
 .../nixos-rebuild-ng/0001-replacements.patch  | 47 +++++++++++++++++++
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   | 21 ++++-----
 .../src/nixos_rebuild/constants.py            | 14 ++----
 3 files changed, 62 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
new file mode 100644
index 000000000000..deceabacd253
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
@@ -0,0 +1,47 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Philip Taron <philip.taron@gmail.com>
+Date: Wed, 22 Oct 2025 17:02:15 -0700
+Subject: [PATCH] nixos-rebuild-ng: patch out actual replacements
+
+Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src`
+---
+ nixos_rebuild/constants.py | 6 +++---
+ pyproject.toml             | 6 +++---
+ 2 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/nixos_rebuild/constants.py b/nixos_rebuild/constants.py
+index c567796c590b..daa856a11430 100644
+--- a/nixos_rebuild/constants.py
++++ b/nixos_rebuild/constants.py
+@@ -2,6 +2,6 @@ from typing import Final
+ 
+ # These are replaced in a patch for the actual derivation; what's below supports running the tool
+ # out of the Nixpkgs repository directly.
+-EXECUTABLE: Final[str] = "nixos-rebuild-ng"
+-WITH_REEXEC: Final[bool] = True
+-WITH_SHELL_FILES: Final[bool] = True
++EXECUTABLE: Final[str] = "@executable@"
++WITH_REEXEC: Final[bool] = @withReexec@
++WITH_SHELL_FILES: Final[bool] = @withShellFiles@
+diff --git a/pyproject.toml b/pyproject.toml
+index 757067db9f06..68dfa825a824 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -3,11 +3,11 @@ requires = ["setuptools"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-name = "nixos-rebuild"
+-version = "0.0.0"
++name = "@executable@"
++version = "@version@"
+ 
+ [project.scripts]
+-nixos-rebuild = "nixos_rebuild:main"
++@executable@ = "nixos_rebuild:main"
+ 
+ [tool.setuptools.package-data]
+ nixos_rebuild = ["*.nix.template"]
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index ae03551174a2..aff7e03be351 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -16,7 +16,7 @@
   nixVersions,
   nixos-rebuild-ng,
   nixosTests,
-  runCommand,
+  replaceVars,
   scdoc,
 
   # Override interface, required to be passed in from `./package.nix`.
@@ -27,10 +27,11 @@
 }:
 let
   executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
+  version = lib.trivial.release;
 in
 buildPythonApplication {
   pname = "nixos-rebuild-ng";
-  version = lib.trivial.release;
+  inherit version;
 
   src = ./src;
 
@@ -56,15 +57,13 @@ buildPythonApplication {
     (lib.getBin nix)
   ];
 
-  postPatch = ''
-    substituteInPlace nixos_rebuild/constants.py \
-      --subst-var-by executable ${executable} \
-      --subst-var-by withReexec ${lib.boolToString withReexec} \
-      --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
-
-    substituteInPlace pyproject.toml \
-      --replace-fail nixos-rebuild ${executable}
-  '';
+  patches = [
+    (replaceVars ./0001-replacements.patch {
+      inherit executable version;
+      withReexec = if withReexec then "True" else "False";
+      withShellFiles = if withShellFiles then "True" else "False";
+    })
+  ];
 
   postInstall = lib.optionalString withShellFiles ''
     scdoc < ${./nixos-rebuild.8.scd} > ${executable}.8
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 03d4bb79eb61..c567796c590b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -1,11 +1,7 @@
-# mypy: disable-error-code=comparison-overlap
 from typing import Final
 
-# Build-time flags
-# Use strings to avoid breaking standalone (e.g.: `python -m nixos_rebuild`)
-# usage
-EXECUTABLE: Final[str] = "@executable@"
-# Use either `== "true"` if the default (e.g.: `python -m nixos_rebuild`) is
-# `False` or `!= "false"` if the default is `True`
-WITH_REEXEC: Final[bool] = "@withReexec@" == "true"
-WITH_SHELL_FILES: Final[bool] = "@withShellFiles@" == "true"
+# These are replaced in a patch for the actual derivation; what's below supports running the tool
+# out of the Nixpkgs repository directly.
+EXECUTABLE: Final[str] = "nixos-rebuild-ng"
+WITH_REEXEC: Final[bool] = True
+WITH_SHELL_FILES: Final[bool] = True
