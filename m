From: "bvcxza" <175357591+bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd: 2.61.0 -> 3.0.0
Date: Fri, 23 Oct 2026 12:44:10 +0000
Message-ID: <577836.patch.6e50f92999b3@nixpkgs.nixlore.dev>
In-Reply-To: <577836@nixpkgs.nixlore.dev>
References: <577836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577836/commits/6e50f92999b3229a2e535d333bb7c01099002d74
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PurpleI2P/i2pd/releases/tag/3.0.0
---
 pkgs/by-name/i2/i2pd/package.nix | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
index b58cfdb949b6..db05823b4493 100644
--- a/pkgs/by-name/i2/i2pd/package.nix
+++ b/pkgs/by-name/i2/i2pd/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  cmake,
+  ninja,
   boost,
   zlib,
   openssl,
@@ -12,20 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "i2pd";
-  version = "2.61.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "PurpleI2P";
     repo = "i2pd";
     tag = finalAttrs.version;
-    hash = "sha256-dfCeY64TGRoTMNvKZk5jrhyRc8b8K03KM7YV5w/pbUM=";
+    hash = "sha256-CoggAEUnGhnUudHxxGvOng4VApWZx744RYdrzG5ftFM=";
   };
 
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
-    substituteInPlace Makefile.osx \
-      --replace-fail "-msse" ""
-  '';
-
   buildInputs = [
     boost
     zlib
@@ -35,18 +32,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    cmake
+    ninja
   ];
 
-  makeFlags = [
-    "USE_UPNP=${lib.boolToYesNo upnpSupport}"
+  cmakeFlags = [
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+    (lib.cmakeBool "WITH_UPNP" upnpSupport)
   ];
 
-  enableParallelBuilding = true;
+  cmakeBuildDir = "cmake-build";
+  cmakeDir = "../build";
 
-  installPhase = ''
-    install -D i2pd $out/bin/i2pd
-    install --mode=444 -D 'contrib/i2pd.service' "$out/etc/systemd/system/i2pd.service"
-    installManPage 'debian/i2pd.1'
+  postInstall = ''
+    install -Dm444 ../contrib/i2pd.service \
+      "$out/etc/systemd/system/i2pd.service"
+    installManPage ../debian/i2pd.1
   '';
 
   meta = {
