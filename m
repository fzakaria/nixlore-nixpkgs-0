From: "Fady Adal" <2masadel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zx: 8.5.4 -> 8.8.5
Date: Wed, 12 Nov 2025 00:26:37 +0000
Message-ID: <460813.patch.910b4ba51ad1@nixpkgs.nixlore.dev>
In-Reply-To: <460813@nixpkgs.nixlore.dev>
References: <460813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460813/commits/910b4ba51ad1403246fb94d7779d3eb8dbb0feea
X-GitHub-Login: f64u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zx/package.nix | 36 ++++++++++------------------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index 72907cae3321..ba3b95dfdb37 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -1,46 +1,27 @@
 {
   lib,
   buildNpmPackage,
-  buildGoModule,
   fetchFromGitHub,
-  esbuild,
   versionCheckHook,
   nix-update-script,
 }:
 
-let
-  esbuild' = esbuild.override {
-    buildGoModule =
-      args:
-      buildGoModule (
-        args
-        // rec {
-          version = "0.25.3";
-          src = fetchFromGitHub {
-            owner = "evanw";
-            repo = "esbuild";
-            tag = "v${version}";
-            hash = "sha256-YYwvz6TCLAtVHsmXLGC+L/CQVAy5qSFU6JS1o5O5Zkg=";
-          };
-          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-        }
-      );
-  };
-in
 buildNpmPackage (finalAttrs: {
   pname = "zx";
-  version = "8.5.4";
+  version = "8.8.5";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     tag = finalAttrs.version;
-    hash = "sha256-328I8SgBIeTCNFH3Ahm9Zb1OCxwGuhWE/iWmDHElbsA=";
+    hash = "sha256-TB4TDGvrMqJgLGm2E3wGLg/uJv3YmbAuxTuZGerj7vM=";
   };
 
-  npmDepsHash = "sha256-R0pCoITmLQBj0T1iIXXN4clpEKDn9wkG5Ke0AedgnlQ=";
+  npmDepsHash = "sha256-yr4oPr4tTFfl+uUc2RJnVkmzSVHrw2adzWuZ+R2bQaU=";
+
+  npmFlags = [ "--legacy-peer-deps" ];
 
-  env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
+  dontNpmBuild = true;
 
   doInstallCheck = true;
 
@@ -53,7 +34,10 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/google/zx";
     changelog = "https://github.com/google/zx/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jlbribeiro ];
+    maintainers = with lib.maintainers; [
+      jlbribeiro
+      f64u
+    ];
     mainProgram = "zx";
   };
 })
