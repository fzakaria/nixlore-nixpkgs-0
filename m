From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kilo: fix build
Date: Sun, 06 Dec 2026 15:08:46 +0000
Message-ID: <598340.patch.4f20a87c44d9@nixpkgs.nixlore.dev>
In-Reply-To: <598340@nixpkgs.nixlore.dev>
References: <598340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598340/commits/4f20a87c44d9f36547d5af5c44c5c39f6ca399aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add nodejs to nativeBuildInputs so patchShebangs patches scripts in
node_modules
- disable compilation of bundled bubblewrap; use bwrap from nixpkgs

(cherry picked from commit 1ddd21fd2640e0f0a6e5d145cb8daf35c817e5a1)
---
 pkgs/by-name/ki/kilo/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index e8232a62ecb8..0e7525b2239f 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -1,12 +1,14 @@
 {
   lib,
   stdenvNoCC,
+  bubblewrap,
   bun,
   fetchFromGitHub,
   installShellFiles,
   makeBinaryWrapper,
   models-dev,
   nix-update-script,
+  nodejs,
   ripgrep,
   sysctl,
   versionCheckHook,
@@ -78,6 +80,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installShellFiles
     makeBinaryWrapper
     models-dev
+    nodejs
     writableTmpDirAsHomeHook
   ];
 
@@ -106,6 +109,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   env.KILO_CHANNEL = "latest";
   env.KILO_VERSION = finalAttrs.version;
+  env.KILO_SKIP_BUNDLED_BWRAP = "1";
   env.MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
 
   buildPhase = ''
@@ -125,6 +129,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ln -s kilo $out/bin/kilocode
 
     wrapProgram $out/bin/kilo \
+      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--set KILO_BWRAP_PATH ${bubblewrap}/bin/bwrap"} \
       --prefix PATH : ${
         lib.makeBinPath (
           [
@@ -191,7 +196,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-darwin"
     ];
-    # Has been broken on all platforms for over a month: https://github.com/NixOS/nixpkgs/issues/542516. Maintainer is irresponsive, mark broken to prevent blocking upstream updates.
-    broken = true;
   };
 })
