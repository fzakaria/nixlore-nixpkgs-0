From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium: 0.32.9 -> 0.33.4
Date: Mon, 05 Oct 2026 21:00:13 +0000
Message-ID: <570624.patch.377893fd9221@nixpkgs.nixlore.dev>
In-Reply-To: <570624@nixpkgs.nixlore.dev>
References: <570624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570624/commits/377893fd9221ca04eb154dc99c7e8c8168efa1f2
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomerium/package.nix | 65 +++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 456d73cf7ca5..0a0a63263ad2 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -2,10 +2,14 @@
   buildGoModule,
   buildNpmPackage,
   runCommand,
+  runCommandCC,
   fetchFromGitHub,
   lib,
   nixosTests,
   pomerium-cli,
+  patchelf,
+  moreutils,
+  jq,
 }:
 
 let
@@ -16,18 +20,35 @@ let
     mapAttrsToList
     ;
 
-  version = "0.32.9";
+  version = "0.33.4";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-TGsbAAGt0nvARgMrYMMFEUA24I0z8aOeB9p2y5FhU3I=";
+    hash = "sha256-oXq7ZZt2DsgUEIB8BvxbTMWVUD5kaLgG8KssYYk8yQg=";
+  };
+  vendorHash = "sha256-CZGgCEUfUj2+7G9OpRrhJvZ3exFxAqWYsBmUd59pYPo=";
+
+  # Needed because buildGoModule does not support go workspaces yet.
+  # We use Go's workspace vendor command.
+  overrideModAttrs = _: {
+    buildPhase = ''
+      runHook preBuild
+
+      go work vendor -e -v
+
+      runHook postBuild
+    '';
   };
-  vendorHash = "sha256-R5YSMHTaBKzHzrVm586QYeMqc6hILr8CLjp1QDupyGY=";
 
   getEnvoy = buildGoModule {
     pname = "pomerium-get-envoy";
-    inherit src version vendorHash;
+    inherit
+      src
+      version
+      vendorHash
+      overrideModAttrs
+      ;
 
     subPackages = [
       "pkg/envoy/get-envoy"
@@ -40,16 +61,21 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "pomerium";
-  inherit src version vendorHash;
+  inherit
+    src
+    version
+    vendorHash
+    overrideModAttrs
+    ;
 
-  envoyBinaries =
-    runCommand "pomerium-envoy-binaries"
+  envoyBinariesRaw =
+    runCommand "pomerium-envoy-binaries-raw"
       {
         nativeBuildInputs = [ getEnvoy ];
 
         outputHashAlgo = "sha256";
         outputHashMode = "recursive";
-        outputHash = "sha256-i2DuOx+fSCwTKavf6zvuRd1AKbk4igrzy2AXinDkyrI=";
+        outputHash = "sha256-SX+LpYGwMb33eVRo6TO7rPUfSlMMfD0N4zvZZRnkG2w=";
 
         meta = {
           homepage = "https://github.com/pomerium/envoy-custom";
@@ -60,7 +86,26 @@ buildGoModule (finalAttrs: {
         mkdir $out
         cd $out
         get-envoy
-        chmod +x envoy-darwin-amd64 envoy-darwin-arm64 envoy-linux-amd64 envoy-linux-arm64
+        chmod +x envoy-darwin-arm64 envoy-linux-amd64 envoy-linux-arm64
+      '';
+  envoyBinaries =
+    runCommandCC "pomerium-envoy-binaries"
+      {
+        nativeBuildInputs = [
+          patchelf
+          moreutils
+          jq
+        ];
+      }
+      ''
+        mkdir $out
+        cp ${finalAttrs.envoyBinariesRaw}/* $out
+        chmod -R +w $out
+
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/envoy-linux-amd64
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/envoy-linux-arm64
+        jq ".digest = \"sha256:$(sha256sum $out/envoy-linux-amd64 | cut -f1 -d' ')\"" $out/envoy-linux-amd64.lock | sponge $out/envoy-linux-amd64.lock
+        jq ".digest = \"sha256:$(sha256sum $out/envoy-linux-arm64 | cut -f1 -d' ')\"" $out/envoy-linux-arm64.lock | sponge $out/envoy-linux-arm64.lock
       '';
 
   ui = buildNpmPackage {
@@ -68,7 +113,7 @@ buildGoModule (finalAttrs: {
     inherit (finalAttrs) version;
     src = "${finalAttrs.src}/ui";
 
-    npmDepsHash = "sha256-2fzINp3LBPHPJlzJnUggPWUZHrjuX9TYPD2XvioonSw=";
+    npmDepsHash = "sha256-Vag3gRsCMCMcf+aPE9MRLweZkiFsY6FjGdlkhgC1CBg=";
 
     installPhase = ''
       runHook preInstall
