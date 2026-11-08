From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paps: 0.8.0 -> 0.8.1
Date: Sun, 08 Nov 2026 08:52:28 +0000
Message-ID: <584866.patch.03fb528c78e4@nixpkgs.nixlore.dev>
In-Reply-To: <584866@nixpkgs.nixlore.dev>
References: <584866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584866/commits/03fb528c78e48de9a0efe11213014c75c7c404e7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/pa/paps/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pa/paps/package.nix b/pkgs/by-name/pa/paps/package.nix
index 140bee6b6f44..24bd0c240c37 100644
--- a/pkgs/by-name/pa/paps/package.nix
+++ b/pkgs/by-name/pa/paps/package.nix
@@ -2,36 +2,27 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
   fmt_11,
   glib,
+  libpaper,
   pango,
   versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "paps";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "dov";
     repo = "paps";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-bNF/kZl/fGAT+He9kMHYj5ERhJwCJJABjhV3H+bs3D0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4SZOIV5Lp1qqC1RH+jYYfgOMmh7uBELIB1o1Bhrtzbw=";
   };
 
-  patches = [
-    # remove when 0.8.1 is released
-    (fetchpatch {
-      url = "https://github.com/dov/paps/commit/e9270aaac5e0b8018a6fad9a562ee48e7b2c3113.patch";
-      name = "fix-g_utf8_next_char-cast";
-      hash = "sha256-fedkyjd8cGFUuUQCbGii7wfMCmK6vye/1/vHWuJiJI4=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -40,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fmt_11
     glib
+    libpaper
     pango
   ];
 
