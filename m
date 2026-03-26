From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmscon: add explicit freetype, fontconfig, zlib deps
Date: Thu, 26 Mar 2026 16:02:32 +0000
Message-ID: <503780.patch.2c203c49265d@nixpkgs.nixlore.dev>
In-Reply-To: <503780@nixpkgs.nixlore.dev>
References: <503780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503780/commits/2c203c49265d2ed6bca8a1ceca4c2ac71d49b0bf
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.3.3 added a new font_freetype backend that directly links against
freetype and fontconfig. These were previously pulled in transitively
via pango -> cairo, but should be explicit since meson now checks for
them directly.

zlib is now a required dependency (used by genunifont and mod-unifont
for compressed font data).
---
 pkgs/by-name/km/kmscon/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index fcff2d310d47..cedf3862c60e 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -9,6 +9,9 @@
   libdrm,
   libGLU,
   libGL,
+  freetype,
+  fontconfig,
+  zlib,
   pango,
   pkg-config,
   docbook_xsl,
@@ -47,6 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libtsm
     libxkbcommon
+    freetype
+    fontconfig
+    zlib
     pango
     systemdLibs
     libgbm
