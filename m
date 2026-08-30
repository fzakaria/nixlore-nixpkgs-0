From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] swiftPackages_ng.swift-testing: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:57 +0000
Message-ID: <557896.patch.c1ab40a70a37@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/c1ab40a70a37398d048766a5c336e7b7f950ebd7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-testing/package.nix      | 84 +++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       | 27 ++++++
 .../compilers/swift_ng/sources-6.2.json       |  3 +
 3 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
new file mode 100644
index 000000000000..80b73625c6dd
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  ninja,
+  stdenv,
+  swift,
+  swift-syntax,
+  swift_release,
+  swift_sources,
+}:
+
+let
+  inherit (stdenv.hostPlatform.extensions) sharedLibrary;
+  buildSharedLibrary = stdenv.buildPlatform.extensions.sharedLibrary;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-testing";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-testing";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-testing) hash;
+  };
+
+  patches = [ ./patches/0001-gnu-install-dirs.patch ];
+
+  postPatch = ''
+    # Need to reference $include, so this can’t be substituted by `replaceVars`.
+    substituteInPlace CMakeLists.txt --replace-fail '@include@' "''${!outputInclude}"
+  '';
+
+  strictDeps = true;
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift
+  ];
+
+  buildInputs = [ swift-syntax ];
+
+  postInstall = (
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        install -D -t "''${!outputDev}/lib/swift/host/plugins/testing" \
+          lib/swift/host/plugins/testing/libTestingMacros${sharedLibrary}
+        install_name_tool "''${!outputLib}/lib/libTesting${sharedLibrary}" \
+          -id "''${!outputLib}/lib/libTesting${sharedLibrary}"
+        install_name_tool "''${!outputDev}/lib/swift/host/plugins/testing/libTestingMacros${buildSharedLibrary}" \
+          -id "''${!outputDev}/lib/swift/host/plugins/testing/libTestingMacros${buildSharedLibrary}"
+      ''
+    else
+      ''
+        install -D -t "''${!outputDev}/lib/swift/host/plugins/testing" \
+          lib/swift/host/plugins/libTestingMacros${sharedLibrary}
+      ''
+  );
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Modern testing package for Swift";
+    homepage = "https://github.com/swiftlang/swift-testing";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.swift.members;
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..caa75758e8c8
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,27 @@
+From 6d92a130bca4f066211e405ee733ea22eed54e37 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 26 Dec 2025 21:20:40 -0500
+Subject: [PATCH] gnu-install-dirs
+
+---
+ CMakeLists.txt | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 38aeda61..2499a8db 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -51,8 +51,8 @@ include(PlatformInfo)
+ include(SwiftModuleInstallation)
+ 
+ option(SwiftTesting_INSTALL_NESTED_SUBDIR "Install libraries under a platform and architecture subdirectory" NO)
+-set(SwiftTesting_INSTALL_LIBDIR "${CMAKE_INSTALL_LIBDIR}/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>$<$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>:/${SwiftTesting_ARCH_SUBDIR}>")
+-set(SwiftTesting_INSTALL_SWIFTMODULEDIR "${CMAKE_INSTALL_LIBDIR}/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>")
++set(SwiftTesting_INSTALL_LIBDIR "${CMAKE_INSTALL_LIBDIR}")
++set(SwiftTesting_INSTALL_SWIFTMODULEDIR "@include@/lib/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>")
+ 
+ add_compile_options($<$<COMPILE_LANGUAGE:Swift>:-no-toolchain-stdlib-rpath>)
+ 
+-- 
+2.51.2
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 3ca74c79e30d..afaff3263e39 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -32,6 +32,9 @@
   "swift-syntax": {
     "hash": "sha256-DMMVJQj590RGGBkTgA89u01ZP2B8kbJTmfu+oxzYPds="
   },
+  "swift-testing": {
+    "hash": "sha256-HgvwoAbUeFTVnrOTNVIgFRLOpGyCQHRgQqulHQ1LYnQ="
+  },
   "swift-tools-support-core": {
     "hash": "sha256-mV+z5sdG/maUzXUhK1vMtsnLCclcjqyXSMO6J2FjBEg="
   }
