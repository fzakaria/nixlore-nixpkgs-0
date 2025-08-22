From: "fyxae" <fyxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zx: 8.5.4 -> 8.8.1
Date: Fri, 22 Aug 2025 23:18:06 +0000
Message-ID: <436014.patch.9a7ef9cc7cda@nixpkgs.nixlore.dev>
In-Reply-To: <436014@nixpkgs.nixlore.dev>
References: <436014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436014/commits/9a7ef9cc7cdaa870917741e1e36de68e91d245cb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/8.5.4...8.8.1

Changelog: https://github.com/google/zx/releases/tag/8.8.1
---
 pkgs/by-name/zx/zx/package.nix | 37 ++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index 72907cae3321..3ad270de6351 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -14,31 +14,40 @@ let
       args:
       buildGoModule (
         args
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
+        // (
+          let
+            version = "0.25.9";
+          in
+          {
+            inherit version;
+            src = fetchFromGitHub {
+              owner = "evanw";
+              repo = "esbuild";
+              tag = "v${version}";
+              hash = "sha256-eaYDUKtTEisSNyb5KN+32JX1yY/UJ4/UDQwzToEMAkw=";
+            };
+            vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+          }
+        )
       );
   };
 in
 buildNpmPackage (finalAttrs: {
   pname = "zx";
-  version = "8.5.4";
+  version = "8.8.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     tag = finalAttrs.version;
-    hash = "sha256-328I8SgBIeTCNFH3Ahm9Zb1OCxwGuhWE/iWmDHElbsA=";
+    hash = "sha256-xiTJoMjnnEb6jPrZvTWMgZJI6S22yyIrN4JiTPeiDpU=";
   };
 
-  npmDepsHash = "sha256-R0pCoITmLQBj0T1iIXXN4clpEKDn9wkG5Ke0AedgnlQ=";
+  npmDepsHash = "sha256-pmZNuYadyD5CnH3AICPx4y8yHCq25Kjkpd+EnCNochI=";
+
+  makeCacheWritable = true;
+
+  npmFlags = [ "--legacy-peer-deps" ];
 
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
 
@@ -46,6 +55,8 @@ buildNpmPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  versionCheckProgramArg = "--version";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
