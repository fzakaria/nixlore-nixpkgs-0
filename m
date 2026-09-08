From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildNimSbom: use lib.extendMkDerivation
Date: Tue, 08 Sep 2026 13:09:21 +0000
Message-ID: <561257.patch.a2341b0d680e@nixpkgs.nixlore.dev>
In-Reply-To: <561257@nixpkgs.nixlore.dev>
References: <561257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257/commits/a2341b0d680e3b788f8b829864bc8465ef6a123d
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: z-ai/glm-5.3-flash
---
 pkgs/build-support/build-nim-sbom.nix | 32 ++++++++++++++++++---------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/build-nim-sbom.nix b/pkgs/build-support/build-nim-sbom.nix
index b0595028e111..d41344c4e9e0 100644
--- a/pkgs/build-support/build-nim-sbom.nix
+++ b/pkgs/build-support/build-nim-sbom.nix
@@ -188,18 +188,30 @@ let
         prevAttrs
     ) prevAttrs prevAttrs.passthru.sbom.components;
 
-  compose =
-    callerArg: sbom: finalAttrs:
-    let
-      callerAttrs = if builtins.isAttrs callerArg then callerArg else callerArg finalAttrs;
-      sbomAttrs = callerAttrs // (applySbom sbom callerAttrs);
-      overrideAttrs = sbomAttrs // (applyOverrides sbomAttrs);
-    in
-    overrideAttrs;
 in
 callerArg: sbomArg:
 let
   sbom = if builtins.isAttrs sbomArg then sbomArg else builtins.fromJSON (builtins.readFile sbomArg);
-  overrideSbom = f: stdenv.mkDerivation (compose callerArg (sbom // (f sbom)));
+
+  mkNimSbomDerivation =
+    sbom':
+    lib.extendMkDerivation {
+      constructDrv = stdenv.mkDerivation;
+
+      extendDrvArgs =
+        finalAttrs: previousAttrs:
+        let
+          sbomAttrs = previousAttrs // (applySbom sbom' previousAttrs);
+        in
+        sbomAttrs // (applyOverrides sbomAttrs);
+
+      transformDrv =
+        drv:
+        drv
+        // {
+          # Allow overriding the SBOM before the derivation is composed.
+          overrideSbom = f: mkNimSbomDerivation (sbom' // (f sbom'));
+        };
+    } callerArg;
 in
-(stdenv.mkDerivation (compose callerArg sbom)) // { inherit overrideSbom; }
+mkNimSbomDerivation sbom
