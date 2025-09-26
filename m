From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skippy-xd: 0.8.0 -> 2025.09.07
Date: Fri, 26 Sep 2025 06:36:51 +0000
Message-ID: <446253.patch.7524bb233174@nixpkgs.nixlore.dev>
In-Reply-To: <446253@nixpkgs.nixlore.dev>
References: <446253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446253/commits/7524bb2331740d30c1379ca21cdecfcdac901405
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skippy-xd/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 8f5fa8f1e789..09b6c5a4d129 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -13,16 +13,20 @@
   giflib,
   pkg-config,
 }:
-stdenv.mkDerivation {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "skippy-xd";
-  version = "0.8.0";
+  version = "2025.09.07";
+
   src = fetchFromGitHub {
     owner = "felixfung";
     repo = "skippy-xd";
-    rev = "30da57cb59ccf77f766718f7d533ddbe533ba241";
-    hash = "sha256-YBUDbI1SHsBI/fA3f3W1sPu3wXSodMbTGvAMqOz7RCM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PxVU0atl5OLINFTM1n3REVA/M9iozkHOW9kPgTU/+qI=";
   };
+
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     xorgproto
     libX11
@@ -34,15 +38,18 @@ stdenv.mkDerivation {
     libjpeg
     giflib
   ];
+
   makeFlags = [ "PREFIX=$(out)" ];
+
   preInstall = ''
     sed -e "s@/etc/xdg@$out&@" -i Makefile
   '';
-  meta = with lib; {
+
+  meta = {
     description = "Expose-style compositing-based standalone window switcher";
     homepage = "https://github.com/felixfung/skippy-xd";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
   };
-}
+})
