From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubikey-manager: 5.8.0 -> 5.9.0
Date: Thu, 22 Jan 2026 16:28:12 +0000
Message-ID: <482739.patch.bfc9a4c34059@nixpkgs.nixlore.dev>
In-Reply-To: <482739@nixpkgs.nixlore.dev>
References: <482739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482739/commits/bfc9a4c3405972a84c50893c680bf8eff789a0ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Yubico/yubikey-manager/compare/5.8.0...5.9.0

Changelog: https://github.com/Yubico/yubikey-manager/releases/tag/5.9.0
---
 pkgs/by-name/yu/yubikey-manager/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-manager/package.nix b/pkgs/by-name/yu/yubikey-manager/package.nix
index ad133173372f..3eb8a6065979 100644
--- a/pkgs/by-name/yu/yubikey-manager/package.nix
+++ b/pkgs/by-name/yu/yubikey-manager/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "yubikey-manager";
-  version = "5.8.0";
+  version = "5.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubikey-manager";
     tag = version;
-    hash = "sha256-Z3krdKP6hhhIxN7nl/k5r30jFVC0kZK9Z6Aqllp/KrA=";
+    hash = "sha256-8SWuhuFeMRIskJRxeb67gA3gdhSDf/vnrYHra6t71Bc=";
   };
 
   postPatch = ''
@@ -33,11 +33,12 @@ python3Packages.buildPythonPackage rec {
   ];
 
   dependencies = with python3Packages; [
+    click
     cryptography
-    pyscard
     fido2
-    click
     keyring
+    pyscard
+    python-pskc
   ];
 
   postInstall = ''
@@ -50,8 +51,9 @@ python3Packages.buildPythonPackage rec {
   '';
 
   nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
+    astroid
     makefun
+    pytestCheckHook
   ];
 
   meta = {
