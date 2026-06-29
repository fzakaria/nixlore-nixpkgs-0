From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libdjinterop: use nixpkgs howard-hinnant-date
Date: Mon, 29 Jun 2026 14:49:41 +0000
Message-ID: <536693.patch.321fd718b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693/commits/321fd718b7f79d392a99521cbbc0aa2d7d807bc9
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/xsco/libdjinterop/issues/185
---
 pkgs/by-name/li/libdjinterop/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
index 306d05487111..6821840baa19 100644
--- a/pkgs/by-name/li/libdjinterop/package.nix
+++ b/pkgs/by-name/li/libdjinterop/package.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   boost,
   cmake,
+  howard-hinnant-date,
   ninja,
   pkg-config,
   sqlite,
@@ -22,6 +24,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Uiz2VZef0+H9NfPgOPT1XVBKCiTXC/n8VKVveXEy40c=";
   };
 
+  patches = [
+    # https://github.com/xsco/libdjinterop/pull/188
+    # adds options to use system howard-hinnant-date and sqlite_modern_cpp
+    # additionally bumps version in CMakeLists.txt, fixed in postPatch
+    (fetchpatch2 {
+      url = "https://github.com/xsco/libdjinterop/commit/d21f713440633e41d37df14c8e5cc16be7595a7a.patch";
+      hash = "sha256-QPgSU1BYl+RAb3sJn5LkbqovhBgCLYw44+d8pr7Tx3M=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+    --replace-fail "VERSION 0.27.2" "VERSION 0.27.1"
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -35,10 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
+    howard-hinnant-date
     sqlite
     zlib
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "SYSTEM_DATE_H" true)
+  ];
+
   meta = {
     homepage = "https://github.com/xsco/libdjinterop";
     description = "C++ library for access to DJ record libraries";
