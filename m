From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libebur128: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:59:29 +0000
Message-ID: <595723.patch.d99c4b9c5b87@nixpkgs.nixlore.dev>
In-Reply-To: <595723@nixpkgs.nixlore.dev>
References: <595723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595723/commits/d99c4b9c5b87bda480f519ae8aa7a47e1b95edfe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libebur128/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libebur128/package.nix b/pkgs/by-name/li/libebur128/package.nix
index b183b2a47a7a..b4d9aaa5ce5c 100644
--- a/pkgs/by-name/li/libebur128/package.nix
+++ b/pkgs/by-name/li/libebur128/package.nix
@@ -5,6 +5,7 @@
   cmake,
   speexdsp,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jiixyj";
     repo = "libebur128";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UKO2k+kKH/dwt2xfaYMrH/GXjEkIrnxh1kGG/3P5d3Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UKO2k+kKH/dwt2xfaYMrH/GXjEkIrnxh1kGG/3P5d3Y=";
   };
 
   nativeBuildInputs = [
@@ -24,10 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ speexdsp ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # https://github.com/jiixyj/libebur128/issues/121
   postPatch = ''
     substituteInPlace ebur128/libebur128.pc.cmake \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
+      --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
   ''
   # Fix the build with CMake 4.
   #
@@ -44,11 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Implementation of the EBU R128 loudness standard";
     homepage = "https://github.com/jiixyj/libebur128";
     license = lib.licenses.mit;
     maintainers = [ ];
+    pkgConfigModules = [ "libebur128" ];
     platforms = lib.platforms.unix;
   };
 })
