From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-tuna: 1.9.11 -> 1.9.12
Date: Mon, 30 Nov 2026 03:09:06 +0000
Message-ID: <595340.patch.c2a681ffa580@nixpkgs.nixlore.dev>
In-Reply-To: <595340@nixpkgs.nixlore.dev>
References: <595340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595340/commits/c2a681ffa5807d0015783c495d917da16a16748e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-tuna/package.nix     | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
index 7a3a774393d3..530ff2f073d1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
@@ -9,11 +9,14 @@
   dbus,
   pkg-config,
   qt6,
+  libmpdclient,
+  taglib,
+  utf8cpp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-tuna";
-  version = "1.9.11";
+  version = "1.9.12";
 
   nativeBuildInputs = [
     cmake
@@ -26,16 +29,22 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     curl
     dbus
+    libmpdclient
+    utf8cpp
   ];
 
   src = fetchFromGitHub {
     owner = "univrsal";
     repo = "tuna";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XB2qQ96HhZRpONE8EOYHbKWvI52EZwkNCyfBv6UkRjU=";
-    fetchSubmodules = true;
+    tag = finalAttrs.version;
+    hash = "sha256-Y7jU3toJgDWf4vvqCmrDGm7q0VL43oTI7ZTlN64CRrM=";
   };
 
+  cmakeFlags = [
+    # deps/CMakeLists.txt fetches taglib at configure time and links it statically
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TAGLIB" "${taglib.src}")
+  ];
+
   dontWrapQtApps = true;
 
   meta = {
