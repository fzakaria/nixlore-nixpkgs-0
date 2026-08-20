From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss-language-server: 0.14.29 -> 0.16.0
Date: Thu, 20 Aug 2026 09:30:25 +0000
Message-ID: <554641.patch.878796b6149d@nixpkgs.nixlore.dev>
In-Reply-To: <554641@nixpkgs.nixlore.dev>
References: <554641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554641/commits/878796b6149d4d0fd9c4bb4968bca8d6e3d4667a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor to use `stdenvNoCC` instead of `stdenv` as no C packages are involved
Updated `buildPhase` comment to point to the current version and line of
code of referenced package.
`patchPhase` removed as upstream has since updated dependency to match with `pnpm-lock.yaml`, see:
 - https://github.com/tailwindlabs/tailwindcss-intellisense/blob/v0.16.0/packages/tailwindcss-language-server/package.json#L51
---
 .../ta/tailwindcss-language-server/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
index 0f31a49b3ec1..81f61b858a42 100644
--- a/pkgs/by-name/ta/tailwindcss-language-server/package.nix
+++ b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   nodejs,
   pnpm_10,
@@ -8,15 +8,15 @@
   pnpmConfigHook,
   nix-update-script,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tailwindcss-language-server";
-  version = "0.14.29";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "tailwindlabs";
     repo = "tailwindcss-intellisense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o5NyU52j3ZyuKWT4lL5U78qz4TBbXerylTl2fdvwqlk=";
+    hash = "sha256-QMTzylHAO5s5VtyBAnHEoxKq8ndRyAdvh/N5xUYRLas=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -25,18 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       pnpmWorkspaces
-      patchPhase
       ;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-excPYLP+81ftU/LwBeO/lmj4Nbefb4dNvpvudg/sx+w=";
+    hash = "sha256-5e6fC+5BwQm9TqZlnZ9GiPlVwCdEePTpUh4m4tt8qy4=";
   };
 
-  patchPhase = ''
-    substituteInPlace ./packages/tailwindcss-language-server/package.json \
-      --replace '"@tailwindcss/oxide": "^4.1.15",' '"@tailwindcss/oxide": "^4.1.14",'
-  '';
-
   nativeBuildInputs = [
     pnpmConfigHook
     pnpm_10
@@ -51,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Must build the "@tailwindcss/language-service" package. Dependency is linked via workspace by "pnpm"
-  # https://github.com/tailwindlabs/tailwindcss-intellisense/blob/v0.14.24/pnpm-lock.yaml#L71
+  # https://github.com/tailwindlabs/tailwindcss-intellisense/blob/v0.16.0/pnpm-lock.yaml#L77
   buildPhase = ''
     runHook preBuild
 
