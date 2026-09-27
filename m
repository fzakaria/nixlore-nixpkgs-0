From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newflasher: modernize
Date: Sun, 27 Sep 2026 05:02:16 +0000
Message-ID: <567336.patch.a53d27da92d5@nixpkgs.nixlore.dev>
In-Reply-To: <567336@nixpkgs.nixlore.dev>
References: <567336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567336/commits/a53d27da92d583911473e56f39996ab418134bf3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/newflasher/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newflasher/package.nix b/pkgs/by-name/ne/newflasher/package.nix
index 3b2842119ffb..06ffc58ddb1c 100644
--- a/pkgs/by-name/ne/newflasher/package.nix
+++ b/pkgs/by-name/ne/newflasher/package.nix
@@ -2,14 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installShellFiles,
   expat,
   zlib,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newflasher";
   version = "61";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "munjeni";
     repo = "newflasher";
@@ -17,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9qEGFzA5sMn+1MOKNTJeBukurzytksXitgXraPL0KDU=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [
     expat
     zlib
@@ -24,10 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 newflasher $out/bin/newflasher
+    installBin newflasher
+    installManPage newflasher.1
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Flash tool for new Sony flash tool protocol (Xperia XZ Premium and newer)";
     homepage = "https://github.com/munjeni/newflasher";
