From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: fork and cleanup
Date: Fri, 24 Apr 2026 11:20:20 +0000
Message-ID: <513058.patch.58e0bf6a12a9@nixpkgs.nixlore.dev>
In-Reply-To: <513058@nixpkgs.nixlore.dev>
References: <513058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513058/commits/58e0bf6a12a971fc9997c04a7e3b0793dc6e6eaf
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix | 34 +++++------------------------
 1 file changed, 5 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 5515b87c117f..72ecbf511b17 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -66,25 +66,19 @@ stdenv'.mkDerivation (finalAttrs: {
     "xcrun"
   ];
 
-  version = "0.1.1-unstable-2019-11-20";
+  version = "0.2.0";
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "viraptor";
     repo = "xcbuild";
-    rev = "dbaee552d2f13640773eb1ad3c79c0d2aca7229c";
-    hash = "sha256-7mvSuRCWU/LlIBdmnC59F4SSzJPEcQhlmEK13PNe1xc=";
+    tag = finalAttrs.version;
+    hash = "sha256-YAU+AUtUs49aTG5r1eJAeJPuS9XJf8IoFcRisIVyAgQ=";
   };
 
   patches = [
-    # Add missing header for `abort`
-    ./patches/includes.patch
     # Prevent xcrun from recursively invoking itself but still find native toolchain binaries
     ./patches/Use-system-toolchain-for-usr-bin.patch
     # Suppress warnings due to newer SDKs with unknown keys
     ./patches/Suppress-unknown-key-warnings.patch
-    # Don't pipe stdout / stderr of processes launched by xcrun
-    ./patches/fix-interactive-apps.patch
-    # Fallback to $HOME and correctly handle missing home directories
-    ./patches/fix-no-home-directory-crash.patch
   ];
 
   prePatch = ''
@@ -93,17 +87,7 @@ stdenv'.mkDerivation (finalAttrs: {
     cp -r --no-preserve=all ${linenoise} ThirdParty/linenoise
   '';
 
-  postPatch = ''
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/TouchResolver.cpp \
-      --replace-fail "/usr/bin/touch" "touch"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/MakeDirectoryResolver.cpp \
-      --replace-fail "/bin/mkdir" "mkdir"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/SymlinkResolver.cpp \
-      --replace-fail "/bin/ln" "ln"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/ScriptResolver.cpp \
-      --replace-fail "/bin/sh" "sh"
-  ''
-  + lib.optionalString (!stdenv'.hostPlatform.isDarwin) ''
+  postPatch = lib.optionalString (!stdenv'.hostPlatform.isDarwin) ''
     # Fix build on gcc-13 due to missing includes
     sed -e '1i #include <cstdint>' -i \
       Libraries/libutil/Headers/libutil/Permissions.h \
@@ -123,14 +107,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
-
-  # CMake 4 dropped support of versions lower than 3.5, and versions
-  # lower than 3.10 are deprecated.
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ];
-
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
