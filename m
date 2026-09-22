From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libmatroska: 1.7.1 -> 1.7.2
Date: Tue, 22 Sep 2026 14:10:19 +0000
Message-ID: <565863.patch.c83485e7f4c7@nixpkgs.nixlore.dev>
In-Reply-To: <565863@nixpkgs.nixlore.dev>
References: <565863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565863/commits/c83485e7f4c76289608f5065b05cc9bbd3530a95
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa9befac202c2c92aa133627b867607c57dea836)
---
 pkgs/by-name/li/libmatroska/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index e37c23943ba0..64cc00998e20 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   libebml,
   nix-update-script,
@@ -14,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmatroska";
-  version = "1.7.1";
+  version = "1.7.2";
 
   outputs = [
     "dev"
@@ -25,17 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Matroska-Org";
     repo = "libmatroska";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
+    hash = "sha256-FedoJxUsRgKQn41PZGBaeF0O29PVQEOK20LsNMK3xHo=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "libmatroska-fix-cmake-4.patch";
-      url = "https://github.com/Matroska-Org/libmatroska/commit/dc80e194e93e6f0e25c8ad3e015d83aca2a99e10.patch";
-      hash = "sha256-2dKRJ6z5rOrLJ5agvXQ6k8TPi5rTMA3H1wCO2F5tBbc=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
