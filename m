From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] tokei: add versionCheckHook
Date: Tue, 29 Jul 2025 17:01:47 +0000
Message-ID: <429408.patch.85bb4e931f64@nixpkgs.nixlore.dev>
In-Reply-To: <429408@nixpkgs.nixlore.dev>
References: <429408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429408/commits/85bb4e931f645f611ff27f2ef626af803e357acb
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec4ef6302c05ce4b5240fe657aade79f56c911a3)
---
 pkgs/by-name/to/tokei/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index c821542ac132..d6556bde3efa 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -6,6 +6,7 @@
   fetchpatch2,
   libiconv,
   zlib,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # enable all output formats
   buildFeatures = [ "all" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "Count your code, quickly";
     longDescription = ''
