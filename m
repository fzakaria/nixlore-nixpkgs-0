From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normalize: fix build on gcc15
Date: Thu, 01 Jan 2026 13:28:42 +0000
Message-ID: <475899.patch.487f74ad5799@nixpkgs.nixlore.dev>
In-Reply-To: <475899@nixpkgs.nixlore.dev>
References: <475899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475899/commits/487f74ad579999791710f3abe27446f374b401e8
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normalize/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/normalize/package.nix b/pkgs/by-name/no/normalize/package.nix
index 3c4b40a11803..8d75160b5942 100644
--- a/pkgs/by-name/no/normalize/package.nix
+++ b/pkgs/by-name/no/normalize/package.nix
@@ -5,15 +5,24 @@
   libmad,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "normalize";
   version = "0.7.7";
 
   src = fetchurl {
-    url = "mirror://savannah/normalize/${pname}-${version}.tar.gz";
-    sha256 = "1n5khss10vjjp6w69q9qcl4kqfkd0pr555lgqghrchn6rjms4mb0";
+    url = "mirror://savannah/normalize/normalize-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YFWiq8zGQpbhw4+WUvIFbTo8CWU44WS4uVJuELSGs9g=";
   };
 
+  postPatch = ''
+    sed -e '1i #include <string.h>' -i nid3lib/frame_desc.c
+    substituteInPlace nid3lib/frame_desc.c \
+      --replace-fail "int strcmp();" ""
+    sed -e '1i #include <unistd.h>' -i nid3lib/write.c
+    substituteInPlace nid3lib/write.c \
+      --replace-fail "int ftruncate();" ""
+  '';
+
   buildInputs = [ libmad ];
 
   meta = {
@@ -22,4 +31,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
