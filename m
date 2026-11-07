From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: run tests, clean up cmake
Date: Sat, 07 Nov 2026 22:35:23 +0000
Message-ID: <584725.patch.577d57be6d23@nixpkgs.nixlore.dev>
In-Reply-To: <584725@nixpkgs.nixlore.dev>
References: <584725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584725/commits/577d57be6d239758b49c32cf465e96f2c4297c63
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- stop specify the cmake flag that forces -Werror off. as a tls library,
  it is important that we don't miss any warnings which might indicate
  real issues (and report them to upstream as appropriate). this is one
  place where it seems best to be reactive.
- drop `S2N_NO_PQ`, as this no longer exists upstream: https://github.com/aws/s2n-tls/commit/8b10ecf26b3bb0ce4af6c18e0a5088c2e3dff209
- ensure that the cmake files get installed into the `$dev` output as
  one would expect, since it's located in a slightly nonstandard path
- specify `meta.changelog`
- run tests, disabling the two that try to access paths for the system
  certificate store. this is not available in the nix build sandbox.
---
 pkgs/by-name/s2/s2n-tls/package.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index ae4cb7d41f0f..201c70440d84 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -3,10 +3,10 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ninja,
   openssl,
   nix,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
   version = "1.7.12";
@@ -18,31 +18,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2DbRhS4TQCK8ttFLVlIL9QYa1LHMJSoZWF9q7qVqGaY=";
   };
 
-  nativeBuildInputs = [ cmake ];
-
   outputs = [
     "out"
     "dev"
   ];
 
-  buildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
-
   strictDeps = true;
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMips64 [
-    # See https://github.com/aws/s2n-tls/issues/1592 and https://github.com/aws/s2n-tls/pull/1609
-    "-DS2N_NO_PQ=ON"
+  nativeBuildInputs = [
+    cmake
+    ninja
   ];
 
+  buildInputs = [ openssl ];
+
   propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
 
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+
+  doCheck = true;
+  preCheck = "unset NIX_SSL_CERT_FILE";
+
   postInstall = ''
+    moveToOutput lib/s2n/cmake "$dev"
+
     # Glob for 'shared' or 'static' subdir
-    for f in $out/lib/s2n/cmake/*/s2n-targets.cmake; do
+    for f in $dev/lib/s2n/cmake/*/s2n-targets.cmake; do
       substituteInPlace "$f" \
         --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
     done
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C99 implementation of the TLS/SSL protocols";
     homepage = "https://github.com/aws/s2n-tls";
+    changelog = "https://github.com/aws/s2n-tls/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ ];
