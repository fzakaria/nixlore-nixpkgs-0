From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gtkgreet: clean up and modernize
Date: Tue, 22 Jul 2025 19:14:07 +0000
Message-ID: <427540.patch.478930a7126a@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/478930a7126a919b0494c4380d252f24413ad85b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removed `with lib;`
- replaced `rec` with `finalAttrs`
- updated fetcher attrs
---
 pkgs/by-name/gt/gtkgreet/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gt/gtkgreet/package.nix b/pkgs/by-name/gt/gtkgreet/package.nix
index 425e4c1790b3..27fa029536c7 100644
--- a/pkgs/by-name/gt/gtkgreet/package.nix
+++ b/pkgs/by-name/gt/gtkgreet/package.nix
@@ -14,15 +14,15 @@
   scdoc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtkgreet";
   version = "0.8";
 
   src = fetchFromSourcehut {
     owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
+    repo = "gtkgreet";
+    rev = finalAttrs.version;
+    hash = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -54,12 +54,12 @@ stdenv.mkDerivation rec {
   # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
   env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
-  meta = with lib; {
+  meta = {
     description = "GTK based greeter for greetd, to be run under cage or similar";
     homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
     mainProgram = "gtkgreet";
   };
-}
+})
