From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melmatcheq-lv2: 0.1 -> 0.1-unstable-2025-01-30
Date: Sat, 08 Nov 2025 18:22:27 +0000
Message-ID: <459831.patch.a1307f4592cf@nixpkgs.nixlore.dev>
In-Reply-To: <459831@nixpkgs.nixlore.dev>
References: <459831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459831/commits/a1307f4592cf562470bc5e31403405afda3f2a03
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melmatcheq-lv2/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/melmatcheq-lv2/package.nix b/pkgs/by-name/me/melmatcheq-lv2/package.nix
index 6d2d3c991488..82423408c7cd 100644
--- a/pkgs/by-name/me/melmatcheq-lv2/package.nix
+++ b/pkgs/by-name/me/melmatcheq-lv2/package.nix
@@ -9,15 +9,15 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "MelMatchEQ.lv2";
-  version = "0.1";
+  version = "0.1-unstable-2025-01-30";
 
   src = fetchFromGitHub {
     owner = "brummer10";
     repo = "MelMatchEQ.lv2";
-    rev = "v${version}";
-    sha256 = "1s805jgb9msxfq9047s7pxrngizb00w8sm4z94iii80ba65rd20x";
+    rev = "bee24593209d5c53fdafa62cb43aeeab6c5e880f";
+    hash = "sha256-eceY79s1X0gv0SsC4jJsFh7tq3VxQhcY9/bfJqYUxmk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -30,11 +30,11 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/brummer10/MelMatchEQ.lv2";
     description = "Profiling EQ using a 26 step Mel Frequency Band";
-    maintainers = with maintainers; [ magnetophon ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
   };
 }
