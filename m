From: "ghbrown" <gabriel.h.brown@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komorebi: fix by moving to webkitgtk_4_1
Date: Wed, 25 Mar 2026 19:34:33 +0000
Message-ID: <503484.patch.358b2e106a38@nixpkgs.nixlore.dev>
In-Reply-To: <503484@nixpkgs.nixlore.dev>
References: <503484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503484/commits/358b2e106a381d25a8398bab0737bca027244012
X-GitHub-Login: ghbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use replace-fail

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 pkgs/by-name/ko/komorebi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/komorebi/package.nix b/pkgs/by-name/ko/komorebi/package.nix
index 9bc58263357d..8dba64355fe6 100644
--- a/pkgs/by-name/ko/komorebi/package.nix
+++ b/pkgs/by-name/ko/komorebi/package.nix
@@ -8,7 +8,7 @@
   glib,
   gtk3,
   libgee,
-  # webkitgtk_4_0,
+  webkitgtk_4_1,
   clutter-gtk,
   clutter-gst,
   ninja,
@@ -39,16 +39,17 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libgee
-    # webkitgtk_4_0
+    webkitgtk_4_1
     clutter-gtk
     clutter-gst
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build --replace-fail "webkit2gtk-4.0" "webkit2gtk-4.1"
+  '';
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
     description = "Beautiful and customizable wallpaper manager for Linux";
     homepage = "https://github.com/Komorebi-Fork/komorebi";
     license = lib.licenses.gpl3Only;
