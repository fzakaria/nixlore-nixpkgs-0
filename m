From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/47] rPackages.talib: fix build
Date: Tue, 07 Jul 2026 15:56:50 +0000
Message-ID: <539315.patch.01ca76dcbc3e@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/01ca76dcbc3e48f87d60aca98d9429f4c3edcbef
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dc67b8ae8b22..4000da75349b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -937,6 +937,7 @@ let
     symbolicQspray = [ pkgs.pkg-config ];
     sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
+    talib = [ pkgs.pkg-config ];
     tergo = with pkgs; [
       cargo
       rustc
@@ -1698,6 +1699,7 @@ let
       fontconfig
       freetype
     ];
+    talib = [ pkgs.ta-lib ];
     tcltk2 = with pkgs; [
       tcl
       tk
@@ -2839,6 +2841,13 @@ let
       '';
     });
 
+    talib = old.talib.overrideAttrs (attrs: {
+      # the conftest.c compilation test fails because for some reason ta-lib doesn't link libm
+      env = (attrs.env or { }) // {
+        NIX_LDFLAGS = (attrs.env.NIX_LDFLAGS or "") + " -lm";
+      };
+    });
+
     tesseract = old.tesseract.overrideAttrs (_: {
       preConfigure = ''
         substituteInPlace configure \
