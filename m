From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kivy: Small improvements
Date: Tue, 26 Aug 2025 15:56:19 +0000
Message-ID: <437165.patch.7e34e7d6db43@nixpkgs.nixlore.dev>
In-Reply-To: <437165@nixpkgs.nixlore.dev>
References: <437165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437165/commits/7e34e7d6db43268ee3982b8951d71efa2b6a58e0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Get guaranteed-correct output of mtdev with library file via lib.getLib
- Move all environment variables into env attrset
- Drop meta-wide "with lib"
---
 .../python-modules/kivy/default.nix           | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 84488c615402..3eff452ef759 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace kivy/lib/mtdev.py \
-      --replace-fail "LoadLibrary('libmtdev.so.1')" "LoadLibrary('${mtdev}/lib/libmtdev.so.1')"
+      --replace-fail "LoadLibrary('libmtdev.so.1')" "LoadLibrary('${lib.getLib mtdev}/lib/libmtdev.so.1')"
   '';
 
   build-system = [
@@ -95,20 +95,24 @@ buildPythonPackage rec {
     filetype
   ];
 
-  KIVY_NO_CONFIG = 1;
-  KIVY_NO_ARGS = 1;
-  KIVY_NO_FILELOG = 1;
-  # prefer pkg-config over hardcoded framework paths
-  USE_OSX_FRAMEWORKS = 0;
-  # work around python distutils compiling C++ with $CC (see issue #26709)
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isGNU [
-      "-Wno-error=incompatible-pointer-types"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
-    ]
-  );
+  env = {
+    KIVY_NO_CONFIG = 1;
+    KIVY_NO_ARGS = 1;
+    KIVY_NO_FILELOG = 1;
+
+    # prefer pkg-config over hardcoded framework paths
+    USE_OSX_FRAMEWORKS = 0;
+
+    # work around python distutils compiling C++ with $CC (see issue #26709)
+    NIX_CFLAGS_COMPILE = toString (
+      lib.optionals stdenv.cc.isGNU [
+        "-Wno-error=incompatible-pointer-types"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+      ]
+    );
+  };
 
   /*
     We cannot run tests as Kivy tries to import itself before being fully
@@ -117,11 +121,11 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "kivy" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/kivy/kivy/releases/tag/${src.tag}";
     description = "Library for rapid development of hardware-accelerated multitouch applications";
     homepage = "https://github.com/kivy/kivy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ risson ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ risson ];
   };
 }
