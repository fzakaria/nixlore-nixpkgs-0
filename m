From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphicsmagick: add patch for CVE-2026-103118
Date: Sun, 04 Oct 2026 11:00:12 +0000
Message-ID: <570125.patch.112d01b3253d@nixpkgs.nixlore.dev>
In-Reply-To: <570125@nixpkgs.nixlore.dev>
References: <570125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570125/commits/112d01b3253d556fc8f0969a58339a3aeab07420
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/569075
---
 pkgs/by-name/gr/graphicsmagick/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index 29e669edc997..606cc56051b5 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   coreutils,
   fetchurl,
+  fetchpatch2,
   fixDarwinDylibNames,
   freetype,
   ghostscript,
@@ -35,6 +36,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-khjreBeREPkTcQZqt1yztN0DS5u0ZLKc6bq3oRl5Iys=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://foss.heptapod.net/graphicsmagick/graphicsmagick/-/commit/627b5b1b2fc2.patch";
+      hash = "sha256-J9T5+nxwzWp3DgaLeEXcu9XM1SwBUpIUqGPHpyfgcgE=";
+      name = "CVE-2026-103118.patch";
+      excludes = [
+        "magick/version.h"
+        "magick/gm_messages.mc"
+        "www/*"
+        "ChangeLog"
+        "VisualMagick/*"
+      ];
+    })
+  ];
+
   outputs = [
     "out"
     "man"
