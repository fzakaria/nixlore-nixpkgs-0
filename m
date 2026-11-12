From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zopfli: enable structuredAttrs, use finalAttrs
Date: Thu, 12 Nov 2026 18:12:09 +0000
Message-ID: <587294.patch.e6481e68b1cb@nixpkgs.nixlore.dev>
In-Reply-To: <587294@nixpkgs.nixlore.dev>
References: <587294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587294/commits/e6481e68b1cb6910392da1a17d7afde574caa8af
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zopfli/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zo/zopfli/package.nix b/pkgs/by-name/zo/zopfli/package.nix
index 26036e165363..d9006e9a25ae 100644
--- a/pkgs/by-name/zo/zopfli/package.nix
+++ b/pkgs/by-name/zo/zopfli/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zopfli";
   version = "1.0.3";
   outputs = [
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "google";
     repo = "zopfli";
-    rev = "${pname}-${version}";
-    name = "${pname}-${version}-src";
+    tag = "zopfli-${finalAttrs.version}";
+    name = "zopfli-${finalAttrs.version}-src";
     sha256 = "0dr8n4j5nj2h9n208jns56wglw59gg4qm3s7c6y3hs75d0nnkhm4";
   };
 
@@ -46,8 +46,10 @@ stdenv.mkDerivation rec {
     cp $src/src/zopfli/*.h $dev/include/
   '';
 
+  __structuredAttrs = true;
+
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "Very good, but slow, deflate or zlib compression";
     longDescription = ''
       Zopfli Compression Algorithm is a compression library programmed
@@ -64,4 +66,4 @@ stdenv.mkDerivation rec {
       edef
     ];
   };
-}
+})
