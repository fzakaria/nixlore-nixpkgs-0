From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Mon, 29 Jun 2026 14:49:40 +0000
Message-ID: <536693.patch.51d13e959ce4@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693/commits/51d13e959ce4ab9082db71d555860f10bd313201
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/xsco/libdjinterop/compare/0.26.1...0.27.1
---
 pkgs/by-name/li/libdjinterop/package.nix | 13 ++-----------
 pkgs/by-name/mi/mixxx/package.nix        |  2 +-
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
index 39a567f33569..306d05487111 100644
--- a/pkgs/by-name/li/libdjinterop/package.nix
+++ b/pkgs/by-name/li/libdjinterop/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   boost,
   cmake,
   ninja,
@@ -14,23 +13,15 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdjinterop";
 
-  version = "0.26.1";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "xsco";
     repo = "libdjinterop";
     rev = finalAttrs.version;
-    hash = "sha256-HwNhCemqVR1xNSbcht0AuwTfpRhVi70ZH5ksSTSRFoc=";
+    hash = "sha256-Uiz2VZef0+H9NfPgOPT1XVBKCiTXC/n8VKVveXEy40c=";
   };
 
-  patches = [
-    # https://github.com/xsco/libdjinterop/pull/161
-    (fetchpatch2 {
-      url = "https://github.com/xsco/libdjinterop/commit/94ce315cd5155bd031eeccfec12fbeb8e399dd14.patch";
-      hash = "sha256-WahMsFeetSlHHiIyaC04YxTiXDxD1ooASqoIP2TK9R0=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
index 56fe90569eef..aae7c95038a2 100644
--- a/pkgs/by-name/mi/mixxx/package.nix
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Should be removed when bumping to 2.6.x
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.26.1"
+      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.27.1"
   '';
 
   nativeBuildInputs = [
