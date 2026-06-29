From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pidginPackages.tdlib-purple: update and switch to fork
Date: Mon, 29 Jun 2026 17:17:37 +0000
Message-ID: <536731.patch.15e1eda2df19@nixpkgs.nixlore.dev>
In-Reply-To: <536731@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731/commits/15e1eda2df199be933151127596b42456156600e
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/tdlib-purple/default.nix   | 25 ++++++-------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
index d9c14c363579..fbb72bb9ae5e 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
@@ -2,32 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   libwebp,
   pidgin,
   tdlib,
+  openssl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "tdlib-purple";
-  version = "0.8.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
-    owner = "ars3niy";
+    owner = "adrighem";
     repo = "tdlib-purple";
-    rev = "v${version}";
-    sha256 = "sha256-mrowzTtNLyMc2WwLVIop8Mg2DbyiQs0OPXmJuM9QUnM=";
+    rev = "tdlib-purple-v${version}";
+    sha256 = "";
   };
 
-  patches = [
-    # Update to tdlib 1.8.0
-    (fetchpatch {
-      url = "https://github.com/ars3niy/tdlib-purple/commit/8c87b899ddbec32ec6ab4a34ddf0dc770f97d396.patch";
-      sha256 = "sha256-sysPYPno+wS8mZwQAXtX5eVnhwKAZrtr5gXuddN3mko=";
-    })
-  ];
-
   preConfigure = ''
     sed -i -e 's|DESTINATION.*PURPLE_PLUGIN_DIR}|DESTINATION "lib/purple-2|' CMakeLists.txt
     sed -i -e 's|DESTINATION.*PURPLE_DATA_DIR}|DESTINATION "share|' CMakeLists.txt
@@ -38,6 +30,7 @@ stdenv.mkDerivation rec {
     libwebp
     pidgin
     tdlib
+    openssl
   ];
 
   cmakeFlags = [ "-DNoVoip=True" ]; # libtgvoip required
@@ -47,14 +40,10 @@ stdenv.mkDerivation rec {
   );
 
   meta = {
-    homepage = "https://github.com/ars3niy/tdlib-purple";
+    homepage = "https://github.com/adrighem/tdlib-purple";
     description = "libpurple Telegram plugin using tdlib";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
-
-    # tdlib-purple is not actively maintained and currently not
-    # compatible with recent versions of tdlib
-    broken = true;
   };
 }
