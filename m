From: "Pranav Tenginkai" <tenginkai@dmz.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nncp: 8.12.1 -> 8.13.0
Date: Sun, 28 Sep 2025 15:29:24 +0000
Message-ID: <446930.patch.6592ef8f8ed6@nixpkgs.nixlore.dev>
In-Reply-To: <446930@nixpkgs.nixlore.dev>
References: <446930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446930/commits/6592ef8f8ed6edaa2891435352ca403130b1e949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nncp/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nn/nncp/package.nix b/pkgs/by-name/nn/nncp/package.nix
index 28a7609bc8da..35af3eb22ff1 100644
--- a/pkgs/by-name/nn/nncp/package.nix
+++ b/pkgs/by-name/nn/nncp/package.nix
@@ -8,11 +8,12 @@
   perl,
   stdenv,
   writeShellScript,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nncp";
-  version = "8.12.1";
+  version = "8.13.0";
   outputs = [
     "out"
     "doc"
@@ -21,13 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://www.nncpgo.org/download/nncp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-yTwndQ43aBCned7iKPZm70zCC3zMapf2GXtornjiZos=";
+    # This hash was published on the mailing list as nncp-8.13.0.tar.xz.meta4.
+    sha256 = "8ce3680e98005198d8975e031760b3a9b33be6d2d61844c799f778ca233d05f4";
   };
 
   nativeBuildInputs = [
     go
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   # Build parameters
   CFGPATH = cfgPath;
   SENDMAIL = "sendmail";
@@ -40,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  doInstallCheck = true;
+  versionCheckProgram = "${builtins.placeholder "out"}/bin/nncp";
+
   installPhase = ''
     runHook preInstall
     PREFIX=$out ./install
