From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.talib: fix build
Date: Sun, 19 Jul 2026 21:57:59 +0000
Message-ID: <543630.patch.4c996b0a9ca3@nixpkgs.nixlore.dev>
In-Reply-To: <543630@nixpkgs.nixlore.dev>
References: <543630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543630/commits/4c996b0a9ca3c7ac296cdd71f65f2bf4f61a030d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0f42fc3dbce8..fd8a873d647b 100644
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
