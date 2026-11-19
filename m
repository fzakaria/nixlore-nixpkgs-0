From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x16: 48 -> 49
Date: Thu, 19 Nov 2026 10:39:56 +0000
Message-ID: <590334.patch.f590dd2f952d@nixpkgs.nixlore.dev>
In-Reply-To: <590334@nixpkgs.nixlore.dev>
References: <590334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590334/commits/f590dd2f952dc31eda3c3ad85663ae6a5c8f2299
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/x1/x16/package.nix | 15 ++-------------
 pkgs/by-name/x1/x16/rom.nix     |  4 ++--
 2 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index f1226c2f2bc9..ce220b559bd4 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -2,35 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   SDL2,
   callPackage,
   zlib,
   nix-update-script,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-emulator";
-  version = "48";
+  version = "49";
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "X16Community";
     repo = "x16-emulator";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-E4TosRoORCWLotOIXROP9oqwqo1IRSa6X13GnmuxE9A=";
+    hash = "sha256-BGo2YCyaWcOkMkzyRBlg8A4rb6hZ19eZTQXkA5Njv/g=";
   };
 
-  # Fix build on GCC 14
-  # TODO: Remove for next release as it should already be included in upstream
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/X16Community/x16-emulator/commit/3da83c93d46a99635cf73a6f9fdcf1bd4a4ae04f.patch";
-      hash = "sha256-DZItqq7B1lXZ6VFsQUdQKn0wt1HaX4ymq2pI2DamY3w=";
-    })
-  ];
-
   # fix build w/ glibc-2.44
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
 
diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index 111e5712798d..e3a80a6daf62 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-rom";
-  version = "48";
+  version = "49";
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "X16Community";
     repo = "x16-rom";
     rev = "r${finalAttrs.version}";
-    hash = "sha256-MXt839wpPdGVFgf1CAqfmWEP2Ws+5uUFOI14vAdUTvk=";
+    hash = "sha256-GckKYgAa9pCsxzrsK3Ke8smQdCAT7bbQnW/sLGBIRNI=";
   };
 
   nativeBuildInputs = [
