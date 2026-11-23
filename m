From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfont_1: patch CVE-2026-109908 and CVE-2026-109920
Date: Mon, 23 Nov 2026 13:17:22 +0000
Message-ID: <592120.patch.b37c500f1c06@nixpkgs.nixlore.dev>
In-Reply-To: <592120@nixpkgs.nixlore.dev>
References: <592120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592120/commits/b37c500f1c064d15ac7b3855bdd31e08d70a8a1e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported from libxfont2. advisory:
https://lists.x.org/archives/xorg-announce/2026-November/003765.html.

Not-cherry-picked-because: package dropped on unstable
---
 pkgs/by-name/li/libxfont_1/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/li/libxfont_1/package.nix b/pkgs/by-name/li/libxfont_1/package.nix
index 421f34dd9afe..01f6d43b7414 100644
--- a/pkgs/by-name/li/libxfont_1/package.nix
+++ b/pkgs/by-name/li/libxfont_1/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   libfontenc,
   xorgproto,
@@ -25,6 +26,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Gn90kHdMh/IFLRRtHg5kUY0y5oSBhKGGVOjQu1eIMkI=";
   };
 
+  patches = [
+    # https://lists.x.org/archives/xorg-announce/2026-November/003765.html
+    (fetchpatch {
+      name = "CVE-2026-109909.patch";
+      url = "https://gitlab.freedesktop.org/xorg/lib/libxfont/-/commit/dc6c313071c8b2929b1bc165e40c8ba62737b576.patch";
+      excludes = [ "Makefile.am" ]; # we don't even run tests
+      hash = "sha256-0MZXbPQ4Rmr2gD9QGE8Bdg5fSyBMnhWiw+8vU+iOPWw=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-109920.patch";
+      url = "https://gitlab.freedesktop.org/xorg/lib/libxfont/-/commit/539f716dabe0137097ed6b8492cae1c3321c4d69.patch";
+      excludes = [ "Makefile.am" ]; # we don't even run tests
+      hash = "sha256-PyBmpYvHgXnBmqjLnICMBIRksg35yaQDuwvZxw8H2LQ=";
+    })
+  ];
+
+  # necessary for CVE-2026-109920.patch
+  postPatch = ''
+    sed -e '1i #include <limits.h>' -i src/bitmap/pcfread.c
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [ pkg-config ];
