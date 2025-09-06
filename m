From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb: fix cross compilation
Date: Sat, 06 Sep 2025 06:09:35 +0000
Message-ID: <440595.patch.6932f4ab19da@nixpkgs.nixlore.dev>
In-Reply-To: <440595@nixpkgs.nixlore.dev>
References: <440595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440595/commits/6932f4ab19da6dddc3b894ab90b5f9450d035a46
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foundationdb/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index c035a8e27bf3..b4e5bd487d76 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -28,14 +28,14 @@ let
     in
     isOdd patch;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "foundationdb";
   version = "7.3.68";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "foundationdb";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-OaV7YyBggeX3vrnI2EYwlWdIGRHOAeP5OZN0Rmd/dnw=";
   };
 
@@ -73,6 +73,10 @@ stdenv.mkDerivation rec {
     # <https://github.com/apple/foundationdb/pull/11788>
     substituteInPlace cmake/CompileBoost.cmake \
       --replace-fail 'find_package(Boost 1.78.0 EXACT ' 'find_package(Boost '
+
+    # Fix cross compilation
+    substituteInPlace cmake/ConfigureCompiler.cmake \
+      --replace-fail 'gcc-ar' '${stdenv.cc.targetPrefix}ar'
   '';
 
   buildInputs = [
@@ -127,6 +131,8 @@ stdenv.mkDerivation rec {
     "-DOPENSSL_USE_STATIC_LIBS=FALSE"
     "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto.so"
     "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl.so"
+
+    "-DCMAKE_AR=${stdenv.cc.targetPrefix}ar"
   ];
 
   # the install phase for cmake is pretty wonky right now since it's not designed to
@@ -149,7 +155,7 @@ stdenv.mkDerivation rec {
     # NB: use the original setup.py.in, so we can substitute VERSION correctly
     cp ../LICENSE ./bindings/python
     substitute ../bindings/python/setup.py.in ./bindings/python/setup.py \
-      --replace 'VERSION' "${version}"
+      --replace 'VERSION' "${finalAttrs.version}"
     rm -f ./bindings/python/setup.py.* ./bindings/python/CMakeLists.txt
     rm -f ./bindings/python/fdb/*.pth # remove useless files
     rm -f ./bindings/python/*.rst ./bindings/python/*.mk
@@ -173,12 +179,13 @@ stdenv.mkDerivation rec {
     description = "Open source, distributed, transactional key-value store";
     homepage = "https://www.foundationdb.org";
     license = lib.licenses.asl20;
-    platforms = [ "x86_64-linux" ] ++ lib.optionals (!(avxEnabled version)) [ "aarch64-linux" ];
-    # Fails when cross-compiling with "/bin/sh: gcc-ar: not found"
-    broken = stdenv.buildPlatform != stdenv.hostPlatform;
+    platforms = [
+      "x86_64-linux"
+    ]
+    ++ lib.optionals (!(avxEnabled finalAttrs.version)) [ "aarch64-linux" ];
     maintainers = with lib.maintainers; [
       thoughtpolice
       kornholi
     ];
   };
-}
+})
