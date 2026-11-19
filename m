From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findomain: 10.0.1 -> 11.0.0
Date: Thu, 19 Nov 2026 12:23:52 +0000
Message-ID: <590407.patch.892e0f613352@nixpkgs.nixlore.dev>
In-Reply-To: <590407@nixpkgs.nixlore.dev>
References: <590407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590407/commits/892e0f6133526f1301382dfaa91b9b46ca103342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Findomain/Findomain/releases/tag/11.0.0
---
 pkgs/by-name/fi/findomain/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/findomain/package.nix b/pkgs/by-name/fi/findomain/package.nix
index 4487624ec997..b027c38aa889 100644
--- a/pkgs/by-name/fi/findomain/package.nix
+++ b/pkgs/by-name/fi/findomain/package.nix
@@ -1,17 +1,20 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
+  rustfmt,
+  sqlite,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "findomain";
-  version = "10.0.1";
+  version = "11.0.0";
 
   __structuredAttrs = true;
 
@@ -19,17 +22,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "findomain";
     repo = "findomain";
     tag = finalAttrs.version;
-    hash = "sha256-qMSVj+qhrx1LPuXWXKzo0v4yirNW2x/o/blNkSVU3Tg=";
+    hash = "sha256-rFEBvbX/mC7D3RyYNqZs5ikqKS14ObUJbDX5bYmPsEU=";
   };
 
-  cargoHash = "sha256-uYhCTjVzkW8menf67pnZfYCMIcNZadoGJvtDmsDDxP8=";
+  cargoHash = "sha256-foEngHn/TAuOkkIwI258mEu23bSU4UYgEDSxNQIBPGc=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    rustfmt
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+    sqlite
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
