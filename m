From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geeqie: replace libchamplain with libchamplain_libsoup3
Date: Wed, 30 Jul 2025 18:12:20 +0000
Message-ID: <429656.patch.0512c74e41ae@nixpkgs.nixlore.dev>
In-Reply-To: <429656@nixpkgs.nixlore.dev>
References: <429656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429656/commits/0512c74e41ae6c910152fd299adbd796f32c6183
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old libchamplain uses libsoup2 which prevents it from building due
to being marked as insecure, see #399078

Closes #429614
---
 pkgs/by-name/ge/geeqie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geeqie/package.nix b/pkgs/by-name/ge/geeqie/package.nix
index 34acd23d3e58..71d8bc8cc6f8 100644
--- a/pkgs/by-name/ge/geeqie/package.nix
+++ b/pkgs/by-name/ge/geeqie/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   lcms2,
   exiv2,
-  libchamplain,
+  libchamplain_libsoup3,
   clutter-gtk,
   ffmpegthumbnailer,
   fbida,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     gtk3
     lcms2
     exiv2
-    libchamplain
+    libchamplain_libsoup3
     clutter-gtk
     ffmpegthumbnailer
     fbida
