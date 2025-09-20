From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] xh: add versionCheckHook
Date: Sat, 20 Sep 2025 16:19:38 +0000
Message-ID: <444685.patch.3b88d4505c5c@nixpkgs.nixlore.dev>
In-Reply-To: <444685@nixpkgs.nixlore.dev>
References: <444685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444685/commits/3b88d4505c5c6cf43438bb8f1a95273e598f7dc0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e13c1026dc25b8c9fdc11faf342196272f322b3a)
---
 pkgs/by-name/xh/xh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index a190346b7e43..9a856e589121 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -7,6 +7,7 @@
   withNativeTls ? true,
   stdenv,
   openssl,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -58,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     $out/bin/xhs --help > /dev/null
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Friendly and fast tool for sending HTTP requests";
     homepage = "https://github.com/ducaale/xh";
