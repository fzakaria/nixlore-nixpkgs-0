From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/55] x11basic: modernize
Date: Fri, 12 Sep 2025 07:46:46 +0000
Message-ID: <442290.patch.62966a27e32c@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/62966a27e32c86a9c2cab5ea52d54182a49cef38
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x11basic/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
index e90eb300ffdc..391d384df6bf 100644
--- a/pkgs/by-name/x1/x11basic/package.nix
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -10,14 +10,14 @@
   SDL2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "X11basic";
   version = "1.27";
 
   src = fetchFromGitHub {
     owner = "kollokollo";
-    repo = pname;
-    rev = version;
+    repo = "X11basic";
+    rev = finalAttrs.version;
     sha256 = "1hpxzdqnjl1fiwgs2vrjg4kxm29c7pqwk3g1m4p5pm4x33a3d1q2";
   };
 
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
     autoconf
     automake
   ];
+
   buildInputs = [
     readline
     libX11
@@ -50,12 +51,11 @@ stdenv.mkDerivation rec {
     cp -r ../examples $out/share/.
   '';
 
-  meta = with lib; {
-    homepage = "https://x11-basic.sourceforge.net/";
+  meta = {
+    homepage = "https://x11-basic.codeberg.page";
     description = "Basic interpreter and compiler with graphics capabilities";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ edwtjo ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ edwtjo ];
+    platforms = lib.platforms.unix;
   };
-
-}
+})
