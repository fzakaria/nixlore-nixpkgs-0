From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netexec: refactor,modernization
Date: Mon, 13 Apr 2026 15:00:22 +0000
Message-ID: <509598.patch.936de4e26638@nixpkgs.nixlore.dev>
In-Reply-To: <509598@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598/commits/936de4e26638ce1bf9d81227e17e252e887793e6
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netexec/package.nix | 54 +++++++++++------------------
 1 file changed, 21 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index d536b99f6613..65c3d0f6a0fb 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -2,31 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python312,
+  python3,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
-let
-  python = python312.override {
-    self = python;
-    packageOverrides = self: super: {
-      impacket = super.impacket.overridePythonAttrs {
-        version = "0.14.0-unstable-2025-12-03";
-        src = fetchFromGitHub {
-          owner = "fortra";
-          repo = "impacket";
-          rev = "caba5facdd3a01b5d0decc6daf5871839f22f792";
-          hash = "sha256-jyn5qSSAipGYhHm2EROwDHa227mnmW+d+0H0/++i1OY=";
-        };
-        # Fix version to be compliant with Python packaging rules
-        postPatch = ''
-          substituteInPlace setup.py \
-            --replace 'version="{}.{}.{}.{}{}"' 'version="{}.{}.{}"'
-        '';
-      };
-    };
-  };
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "netexec";
   version = "1.5.1";
   pyproject = true;
@@ -45,26 +25,25 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "neo4j"
     # No python package in nixpkgs; use bloodhound instead.
     "bloodhound-ce"
+    # Set as git depenencies
+    "oscrypto"
+    "certipy-ad"
+    "impacket"
+    "pynfsclient"
   ];
 
   postPatch = ''
     substituteInPlace nxc/first_run.py \
       --replace-fail "from os import mkdir" "from os import mkdir, chmod" \
       --replace-fail "shutil.copy(default_path, NXC_PATH)" $'shutil.copy(default_path, CONFIG_PATH)\n        chmod(CONFIG_PATH, 0o600)'
-
-    substituteInPlace pyproject.toml \
-      --replace-fail " @ git+https://github.com/Pennyw0rth/Certipy" "" \
-      --replace-fail " @ git+https://github.com/fortra/impacket" "" \
-      --replace-fail " @ git+https://github.com/wbond/oscrypto" "" \
-      --replace-fail " @ git+https://github.com/Pennyw0rth/NfsClient" ""
   '';
 
-  build-system = with python.pkgs; [
+  build-system = with python3.pkgs; [
     poetry-core
     poetry-dynamic-versioning
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3.pkgs; [
     jwt
     aardwolf
     aioconsole
@@ -73,6 +52,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     asyauth
     beautifulsoup4
     bloodhound
+    certihound
     certipy-ad
     dploot
     dsinternals
@@ -81,8 +61,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     masky
     minikerberos
     msgpack
-    msldap
     neo4j
+    oscrypto
     paramiko
     pefile
     pyasn1-modules
@@ -101,7 +81,15 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     xmltodict
   ];
 
-  nativeCheckInputs = with python.pkgs; [ pytestCheckHook ] ++ [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs =
+    with python3.pkgs;
+    [ pytestCheckHook ]
+    ++ [
+      writableTmpDirAsHomeHook
+      versionCheckHook
+    ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   meta = {
     description = "Network service exploitation tool (maintained fork of CrackMapExec)";
