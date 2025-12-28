From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] concurrently: 8.2.2 -> 9.2.1
Date: Sun, 28 Dec 2025 14:02:25 +0000
Message-ID: <474809.patch.c5c977759626@nixpkgs.nixlore.dev>
In-Reply-To: <474809@nixpkgs.nixlore.dev>
References: <474809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474809/commits/c5c977759626a60f29aff30e3ae5d70b37f55752
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60f97180d3aa1a81f09ab72769c276649376a5ed)
---
 pkgs/by-name/co/concurrently/package.nix | 25 ++++++++----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/co/concurrently/package.nix b/pkgs/by-name/co/concurrently/package.nix
index 90f29f095e35..0f2f9a90ee2e 100644
--- a/pkgs/by-name/co/concurrently/package.nix
+++ b/pkgs/by-name/co/concurrently/package.nix
@@ -2,23 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   makeWrapper,
   nodejs,
-  pnpm_8,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "concurrently";
-  version = "8.2.2";
+  version = "9.2.1";
 
   src = fetchFromGitHub {
     owner = "open-cli-tools";
     repo = "concurrently";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VoyVYBOBMguFKnG2VItk1L5BbF72nO7bYJpb7adqICs=";
+    hash = "sha256-PKbrYgQ6D0vxMSxx+aHBo09NJZh5YYfb9Fx9L5Ue8vM=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -26,26 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       src
-      patches
       ;
-    pnpm = pnpm_8;
-    fetcherVersion = 1;
-    hash = "sha256-F1teWIABkK0mqZcK3RdGNKmexI/C59QWSrrD1jYbHt0=";
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-UVsmOneTICl3Ybmv7ebebkXmr1qwNh17dPhL0qlPgyg=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "use-pnpm-8.patch";
-      url = "https://github.com/open-cli-tools/concurrently/commit/0b67a1a5a335396340f4347886fb9d0968a57555.patch";
-      hash = "sha256-mxid2Yl9S6+mpN7OLUCrJ1vS0bQ/UwNiGJ0DL6Zn//Q=";
-    })
-  ];
-
   nativeBuildInputs = [
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_8
+    pnpm_10
   ];
 
   buildPhase = ''
@@ -64,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper "${lib.getExe nodejs}" "$out/bin/concurrently" \
       --add-flags "$out/lib/concurrently/dist/bin/concurrently.js"
     ln -s "$out/bin/concurrently" "$out/bin/con"
+    cp package.json "$out/lib/concurrently/"
 
     runHook postInstall
   '';
