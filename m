From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: move top level override into package.nix
Date: Sat, 31 Jan 2026 19:16:33 +0000
Message-ID: <485704.patch.94875861d0b2@nixpkgs.nixlore.dev>
In-Reply-To: <485704@nixpkgs.nixlore.dev>
References: <485704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485704/commits/94875861d0b2c33d68ad0de64d677b51dbff7e36
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix | 8 +++++---
 pkgs/top-level/all-packages.nix     | 6 ------
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index e9daa2ee4b7f..5515b87c117f 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -8,6 +8,8 @@
   makeBinaryWrapper,
   ninja,
   stdenv,
+  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv
+  stdenv' ? if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv,
   zlib,
 
   # These are deprecated and do nothing. They’re needed for compatibility and will
@@ -56,7 +58,7 @@ let
     sha256 = "sha256-nKxwWuSqr89lvI9Y3QAW5Mo7/iFfMNj/OOQVeA/FWnE=";
   };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv'.mkDerivation (finalAttrs: {
   pname = "xcbuild";
 
   outputs = [
@@ -101,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Libraries/pbxbuild/Sources/Tool/ScriptResolver.cpp \
       --replace-fail "/bin/sh" "sh"
   ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+  + lib.optionalString (!stdenv'.hostPlatform.isDarwin) ''
     # Fix build on gcc-13 due to missing includes
     sed -e '1i #include <cstdint>' -i \
       Libraries/libutil/Headers/libutil/Permissions.h \
@@ -112,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed 1i'#include <sys/sysmacros.h>' \
       -i Libraries/xcassets/Headers/xcassets/Slot/SystemVersion.h
   ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv'.hostPlatform.isDarwin ''
     # Apple Open Sourced LZFSE, but not libcompression, and it isn't
     # part of an impure framework we can add
     substituteInPlace Libraries/libcar/Sources/Rendition.cpp \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa357ead5f9b..7071c103871e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6383,12 +6383,6 @@ with pkgs;
 
   watson-ruby = callPackage ../development/tools/misc/watson-ruby { };
 
-  xcbuild = callPackage ../by-name/xc/xcbuild/package.nix {
-    stdenv =
-      # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
-
   xcbuildHook = makeSetupHook {
     name = "xcbuild-hook";
     propagatedBuildInputs = [ xcbuild ];
