From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dxvk_3: 3.1.1 -> 3.2.1
Date: Wed, 09 Dec 2026 18:41:38 +0000
Message-ID: <599963.patch.7279434b53ca@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/7279434b53ca2b25a110510627b9d6c1b918c1e1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/doitsujin/dxvk/releases/tag/v3.2
https://github.com/doitsujin/dxvk/releases/tag/v3.2.1
---
 pkgs/by-name/dx/dxvk_3/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_3/package.nix b/pkgs/by-name/dx/dxvk_3/package.nix
index fb0ec8faeb74..586809ab3169 100644
--- a/pkgs/by-name/dx/dxvk_3/package.nix
+++ b/pkgs/by-name/dx/dxvk_3/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkgsBuildHost,
+  hwdata,
   glslang,
   meson,
   ninja,
@@ -40,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dxvk";
-  version = "3.1.1";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "doitsujin";
     repo = "dxvk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a9BWTdL1ZSA0Rsf2+N/udDPgSEEEU4idWBzXu8C0pY4=";
+    hash = "sha256-isJjFQHymgW72N4SXBoRTDSI5Nj8Ih5dCJoYVLganoc=";
     fetchSubmodules = true; # Needed for the DirectX headers, libdisplay-info, and dxbc-spirv
   };
 
@@ -69,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
+    hwdata
     glslang
     meson
     ninja
