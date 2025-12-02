From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkcapi: make bashless
Date: Tue, 02 Dec 2025 17:21:48 +0000
Message-ID: <467209.patch.4e050f5676e7@nixpkgs.nixlore.dev>
In-Reply-To: <467209@nixpkgs.nixlore.dev>
References: <467209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467209/commits/4e050f5676e7cd71e91eb849099119558aafc57c
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkcapi/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libkcapi/package.nix b/pkgs/by-name/li/libkcapi/package.nix
index 97009bbe40f9..aea06836eb4e 100644
--- a/pkgs/by-name/li/libkcapi/package.nix
+++ b/pkgs/by-name/li/libkcapi/package.nix
@@ -13,17 +13,24 @@
   kcapi-dgstapp ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libkcapi";
   version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "smuellerDD";
     repo = "libkcapi";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-xOI29cjhUGUeHLaYIrPA5ZwwCE9lBdZG6kaW0lo1uL8=";
   };
 
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals kcapi-test [
+    "selftests"
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   # libkcapi looks also for a host c compiler when cross-compiling
@@ -33,6 +40,7 @@ stdenv.mkDerivation rec {
     buildPackages.stdenv.cc
   ];
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
   configureFlags =
@@ -43,6 +51,11 @@ stdenv.mkDerivation rec {
     ++ lib.optional kcapi-encapp "--enable-kcapi-encapp"
     ++ lib.optional kcapi-dgstapp "--enable-kcapi-dgstapp";
 
+  postInstall = lib.optionalString kcapi-test ''
+    mkdir -p $selftests/bin
+    find $out -iname '*.sh' -exec mv {} $selftests/bin/ \;
+  '';
+
   meta = {
     homepage = "http://www.chronox.de/libkcapi.html";
     description = "Linux Kernel Crypto API User Space Interface Library";
@@ -56,4 +69,4 @@ stdenv.mkDerivation rec {
       thillux
     ];
   };
-}
+})
