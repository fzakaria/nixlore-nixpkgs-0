From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onscripter-en: base package on onscripter
Date: Mon, 13 Oct 2025 00:43:05 +0000
Message-ID: <451514.patch.a9b7e1735999@nixpkgs.nixlore.dev>
In-Reply-To: <451514@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514/commits/a9b7e173599920f737aa36cde62ef504deb09f64
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix Darwin build.
---
 .../on/onscripter-en/fix-darwin-build.patch   |  87 ++++++++++++
 pkgs/by-name/on/onscripter-en/package.nix     | 128 ++++++++++--------
 2 files changed, 162 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/on/onscripter-en/fix-darwin-build.patch

diff --git a/pkgs/by-name/on/onscripter-en/fix-darwin-build.patch b/pkgs/by-name/on/onscripter-en/fix-darwin-build.patch
new file mode 100644
index 000000000000..5c65ba33648a
--- /dev/null
+++ b/pkgs/by-name/on/onscripter-en/fix-darwin-build.patch
@@ -0,0 +1,87 @@
+diff --git a/Info.plist b/Info.plist
+index 977496b..615957f 100644
+--- a/Info.plist
++++ b/Info.plist
+@@ -1,4 +1,3 @@
+-#include "../version.h"
+ <?xml version="1.0" encoding="UTF-8"?>
+ <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+ <plist version="1.0">
+diff --git a/ONScripter.xcodeproj/project.pbxproj b/ONScripter.xcodeproj/project.pbxproj
+index db98945..49a7254 100644
+--- a/ONScripter.xcodeproj/project.pbxproj
++++ b/ONScripter.xcodeproj/project.pbxproj
+@@ -61,7 +61,6 @@
+ 		365D36490BE42E3F00D1832A /* AudioUnit.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A98430BE05D5E00786213 /* AudioUnit.framework */; };
+ 		365D36590BE42E3F00D1832A /* AudioToolbox.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A985B0BE05D8300786213 /* AudioToolbox.framework */; };
+ 		365D37360BE42E4100D1832A /* IOKit.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A993F0BE05DBB00786213 /* IOKit.framework */; };
+-		365D37D40BE42E4200D1832A /* QuickTime.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A99E00BE05DCC00786213 /* QuickTime.framework */; };
+ 		365D37F60BE42E4200D1832A /* Carbon.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A9A050BE05E0800786213 /* Carbon.framework */; };
+ 		365D388C0BE42E4400D1832A /* OpenGL.framework in Frameworks */ = {isa = PBXBuildFile; fileRef = 365A98290BE05D3600786213 /* OpenGL.framework */; };
+ 		36D4F7A60D5D0C6D00B0FA18 /* DirPaths.cpp in Sources */ = {isa = PBXBuildFile; fileRef = 36D4F7A40D5D0C6D00B0FA18 /* DirPaths.cpp */; };
+@@ -407,7 +406,6 @@
+ 				365D36490BE42E3F00D1832A /* AudioUnit.framework in Frameworks */,
+ 				365D36590BE42E3F00D1832A /* AudioToolbox.framework in Frameworks */,
+ 				365D37360BE42E4100D1832A /* IOKit.framework in Frameworks */,
+-				365D37D40BE42E4200D1832A /* QuickTime.framework in Frameworks */,
+ 				365D37F60BE42E4200D1832A /* Carbon.framework in Frameworks */,
+ 				365D388C0BE42E4400D1832A /* OpenGL.framework in Frameworks */,
+ 				E29F3440142C287C00052F81 /* libfreetype.a in Frameworks */,
+@@ -988,6 +986,8 @@
+ /* Begin PBXProject section */
+ 		29B97313FDCFA39411CA2CEA /* Project object */ = {
+ 			isa = PBXProject;
++			attributes = {
++			};
+ 			buildConfigurationList = C01FCF4E08A954540054247B /* Build configuration list for PBXProject "ONScripter" */;
+ 			compatibilityVersion = "Xcode 3.1";
+ 			developmentRegion = English;
+@@ -1401,7 +1401,8 @@
+ 			isa = XCBuildConfiguration;
+ 			buildSettings = {
+ 				ALWAYS_SEARCH_USER_PATHS = NO;
+-				GCC_VERSION = com.apple.compilers.llvmgcc42;
++				GCC_VERSION = "";
++				GCC_WARN_ABOUT_DEPRECATED_FUNCTIONS = NO;
+ 				GCC_WARN_ABOUT_RETURN_TYPE = YES;
+ 				GCC_WARN_UNUSED_VARIABLE = YES;
+ 				HEADER_SEARCH_PATHS = (
+@@ -1411,6 +1412,7 @@
+ 					"\"$(SRCROOT)/\"",
+ 				);
+ 				PREBINDING = NO;
++				SDKROOT = macosx;
+ 			};
+ 			name = Debug;
+ 		};
+@@ -1418,13 +1420,10 @@
+ 			isa = XCBuildConfiguration;
+ 			buildSettings = {
+ 				ALWAYS_SEARCH_USER_PATHS = NO;
+-				ARCHS = (
+-					x86_64,
+-					i386,
+-				);
++				ARCHS = "$(ARCHS_STANDARD)";
+ 				GCC_OPTIMIZATION_LEVEL = 2;
+-				GCC_VERSION = 4.0;
+-				"GCC_VERSION[sdk=macosx10.6][arch=*]" = com.apple.compilers.llvmgcc42;
++				GCC_VERSION = "";
++				GCC_WARN_ABOUT_DEPRECATED_FUNCTIONS = NO;
+ 				GCC_WARN_ABOUT_RETURN_TYPE = YES;
+ 				GCC_WARN_UNUSED_VARIABLE = YES;
+ 				HEADER_SEARCH_PATHS = (
+@@ -1436,10 +1435,11 @@
+ 				OTHER_CPLUSPLUSFLAGS = (
+ 					"-Wl,--gc-sections",
+ 					"$(OTHER_CFLAGS)",
++					"-Wno-format-security",
++					"-Wno-narrowing",
+ 				);
+ 				PREBINDING = NO;
+-				SDKROOT = macosx10.4;
+-				"SDKROOT[arch=x86_64]" = macosx10.6;
++				SDKROOT = macosx;
+ 			};
+ 			name = Release;
+ 		};
diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
index 57c2703b691e..09dd2a203789 100644
--- a/pkgs/by-name/on/onscripter-en/package.nix
+++ b/pkgs/by-name/on/onscripter-en/package.nix
@@ -1,66 +1,88 @@
 {
   lib,
-  SDL,
-  SDL_image,
-  SDL_mixer,
-  SDL_ttf,
+  buildEnv,
   fetchFromGitHub,
-  freetype,
-  libjpeg,
-  libogg,
-  libpng,
-  libvorbis,
+  makeBinaryWrapper,
+  onscripter,
   pkg-config,
-  smpeg,
-  stdenv,
+  xcbuildHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "onscripter-en";
-  version = "20110930";
+let
+  inherit (onscripter) stdenv;
+in
+onscripter.overrideAttrs (
+  final: prev: {
+    pname = "onscripter-en";
+    version = "20110930";
 
-  # The website is not available now. Let's use a Museoa backup
-  src = fetchFromGitHub {
-    owner = "museoa";
-    repo = "onscripter-en";
-    rev = finalAttrs.version;
-    hash = "sha256-Lc5ZlH2C4ER02NmQ6icfiqpzVQdVUnOmdywGjjjSYSg=";
-  };
+    # The website is not available now. Let's use a Museoa backup
+    src = fetchFromGitHub {
+      owner = "museoa";
+      repo = "onscripter-en";
+      rev = final.version;
+      hash = "sha256-Lc5ZlH2C4ER02NmQ6icfiqpzVQdVUnOmdywGjjjSYSg=";
+    };
 
-  nativeBuildInputs = [
-    SDL
-    pkg-config
-    smpeg
-  ];
+    patches = lib.optionals stdenv.isDarwin [
+      # Build with newer compilers and SDKs
+      ./fix-darwin-build.patch
+    ];
 
-  buildInputs = [
-    SDL
-    SDL_image
-    SDL_mixer
-    SDL_ttf
-    freetype
-    libjpeg
-    libogg
-    libpng
-    libvorbis
-    smpeg
-  ];
+    sourceRoot = lib.optionalDrvAttr stdenv.isDarwin "source/macosx";
 
-  configureFlags = [ "--no-werror" ];
+    nativeBuildInputs =
+      prev.nativeBuildInputs
+      ++ [ pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [
+        makeBinaryWrapper
+        xcbuildHook
+      ];
 
-  strictDeps = true;
+    preUnpack =
+      let
+        onscrlib = buildEnv {
+          name = "onscrlib";
+          paths = final.buildInputs;
+          extraOutputsToInstall = [ "dev" ];
+          extraPrefix = "/onscrlib";
+        };
+      in
+      lib.optionalString stdenv.isDarwin ''
+        ln -s ${onscrlib} onscrlib
+      '';
 
-  preBuild = ''
-    sed -i 's/.dll//g' Makefile
-  '';
+    configureFlags = [
+      "--no-werror"
+    ]
+    ++ lib.optionals (!stdenv.cc.isGNU) [
+      "--unsupported-compiler"
+    ];
 
-  meta = {
-    homepage = "https://github.com/museoa/onscripter-en";
-    description = "Japanese visual novel scripting engine";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "onscripter-en";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
+    makefile = "Makefile";
+
+    preBuild = lib.optionalString (!stdenv.isDarwin) ''
+      sed -i 's/.dll//g' Makefile
+    '';
+
+    installPhase = lib.optionalDrvAttr stdenv.isDarwin ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,Applications}
+      cp -R Products/Release/ONScripter.app $out/Applications
+      makeWrapper $out/Applications/ONScripter.app/Contents/MacOS/ONScripter \
+        $out/bin/${lib.escapeShellArg final.meta.mainProgram}
+
+      runHook postInstall
+    '';
+
+    meta = {
+      homepage = "https://github.com/museoa/onscripter-en";
+      description = "English-focused fork of ONScripter";
+      license = lib.licenses.gpl2Plus;
+      mainProgram = "onscripter-en";
+      maintainers = [ ];
+      platforms = lib.platforms.unix;
+    };
+  }
+)
