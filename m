From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphicsmagick: add patch for CVE-2026-103118
Date: Wed, 07 Oct 2026 14:32:43 +0000
Message-ID: <571343.patch.62d88411b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <571343@nixpkgs.nixlore.dev>
References: <571343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571343/commits/62d88411b6f78e137eee931cae965b14d802e731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/569075

(cherry picked from commit 112d01b3253d556fc8f0969a58339a3aeab07420)
---
 pkgs/by-name/gr/graphicsmagick/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index c1bf5eef1084..d7798e6c67b0 100644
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
