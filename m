From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] soundtracker: fix libxml2 detection
Date: Tue, 11 Nov 2025 08:39:53 +0000
Message-ID: <460605.patch.d9e588686e16@nixpkgs.nixlore.dev>
In-Reply-To: <460605@nixpkgs.nixlore.dev>
References: <460605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460605/commits/d9e588686e16bc0a267f7ef9139d3322a91edf28
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundtracker/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
index 373dd28ddd9a..843eea8e9be5 100644
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ b/pkgs/by-name/so/soundtracker/package.nix
@@ -27,7 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-g96Z1SdFGMq7WFI6x+UtmAHPZF0C+tHUOjNhmK2ld8I=";
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'AM_PATH_XML2(2.6.0, [], AC_MSG_ERROR(Fatal error: Need libxml2 >= 2.6.0))' \
+          'PKG_CHECK_MODULES([XML], [libxml-2.0 >= 2.6.0])' \
+      --replace-fail 'XML_CPPFLAGS' 'XML_CFLAGS' \
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Darwin binutils don't support D option for ar
     # ALSA macros are missing on Darwin, causing error
     substituteInPlace configure.ac \
@@ -60,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     jack2
     audiofile
     goocanvas
-    libxml2
+    libxml2 # found by PKG_CHECK_MODULES
     libsndfile
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
