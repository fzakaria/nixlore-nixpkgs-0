From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] suil: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:12:57 +0000
Message-ID: <544746.patch.a8ec42c929cc@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/a8ec42c929cc891dce027aec06c41e79a596c99a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 2 being disabled is already the default, so there's little
reason to keep the support around.
---
 pkgs/by-name/su/suil/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/suil/package.nix b/pkgs/by-name/su/suil/package.nix
index 9a234b973c1b..e884f08fd9cb 100644
--- a/pkgs/by-name/su/suil/package.nix
+++ b/pkgs/by-name/su/suil/package.nix
@@ -16,8 +16,6 @@
   lv2,
 
   # options
-  withGtk2 ? false,
-  gtk2,
   withGtk3 ? true,
   gtk3,
   withQt5 ? true,
@@ -51,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (mesonEnable "gtk2" withGtk2)
+    (mesonEnable "gtk2" false)
     (mesonEnable "gtk3" withGtk3)
     (mesonEnable "qt5" withQt5)
     (mesonEnable "x11" withX11)
@@ -60,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     lv2
   ]
-  ++ lib.optionals withGtk2 [ gtk2 ]
   ++ lib.optionals withGtk3 [ gtk3 ]
   ++ lib.optionals withQt5 (
     with qt5;
