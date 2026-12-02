From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.4.0 -> 19.4.1
Date: Wed, 02 Dec 2026 02:49:21 +0000
Message-ID: <596386.patch.0f59c277e3b2@nixpkgs.nixlore.dev>
In-Reply-To: <596386@nixpkgs.nixlore.dev>
References: <596386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596386/commits/0f59c277e3b2474bc4c74591dc55d646e721d1e2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.0...v19.4.1

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.1
---
 pkgs/by-name/om/omp/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 431d1e5529bb..29f27526cffb 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -25,16 +25,13 @@
   pipewireSupport ? stdenv.hostPlatform.isLinux,
 }:
 let
-  addonName =
-    let
-      inherit (stdenv.hostPlatform) node isx86_64;
-      arch = if isx86_64 then "x64-baseline" else node.arch;
-    in
-    "pi_natives.${node.platform}-${arch}.node";
+  inherit (stdenv.hostPlatform) node;
+
+  addonName = "pi_natives.${node.platform}-${node.arch}.node";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.0";
+  version = "19.4.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vzQog5Z5s9HjeGSumhxQkq363bowagyXDq7ztUB8eR0=";
+    hash = "sha256-qHSJ/E+g46RNafmNv9QDN5SNwlPurzaixMNGwdXHu6o=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-NtIxxnixHUzuFbym3QcNgLkUxXbh38umuWSiKDrSVRY=";
+    hash = "sha256-xG3VKhdFoCMwLifueQyV90XKnF9VOcTzsNtU4VlHxhc=";
   };
 
   postPatch = ''
@@ -91,12 +88,14 @@ stdenv.mkDerivation (finalAttrs: {
     buildPhase = ''
       runHook preBuild
 
+      # ensure node_modules is system agnostic
       bun install \
         --cpu="*" \
+        --libc="*" \
+        --os="*" \
         --frozen-lockfile \
         --ignore-scripts \
-        --no-progress \
-        --os="*"
+        --no-progress
 
       runHook postBuild
     '';
