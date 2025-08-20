From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzflag: switch from fetchurl to fetchFromGitHub
Date: Wed, 20 Aug 2025 20:31:13 +0000
Message-ID: <435385.patch.990dce30e1fb@nixpkgs.nixlore.dev>
In-Reply-To: <435385@nixpkgs.nixlore.dev>
References: <435385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435385/commits/990dce30e1fb1dead0367b1410265079d377b373
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzflag/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bz/bzflag/package.nix b/pkgs/by-name/bz/bzflag/package.nix
index 2871047c4001..ae167ba45cd2 100644
--- a/pkgs/by-name/bz/bzflag/package.nix
+++ b/pkgs/by-name/bz/bzflag/package.nix
@@ -1,7 +1,8 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   pkg-config,
   curl,
   SDL2,
@@ -16,12 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "bzflag";
   version = "2.4.30";
 
-  src = fetchurl {
-    url = "https://download.bzflag.org/bzflag/source/${finalAttrs.version}/bzflag-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-u3i3UOe856p8Eb01kGuwikmsx8UL8pYprzgO7NFTiU0=";
+  src = fetchFromGitHub {
+    owner = "BZFlag-Dev";
+    repo = "bzflag";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6lW3w1n1ZFs+Iw2wd0aJJpSSnymzkNmVLAgreW4l/6k=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
   buildInputs = [
     curl
