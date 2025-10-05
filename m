From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-original: enable AVX2 detection at build time
Date: Sun, 05 Oct 2025 15:14:03 +0000
Message-ID: <448880.patch.b304e0b31bee@nixpkgs.nixlore.dev>
In-Reply-To: <448880@nixpkgs.nixlore.dev>
References: <448880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448880/commits/b304e0b31bee170736ddd2583bb5a7b4244a0d1f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Monkey patch deprecated calls from distutils.ccompiler.spawn to distutils.spawn.spawn

python3Packages.pygame-original: fix eval
---
 .../pygame-original/default.nix               | 15 +++++++++----
 .../pygame-original/fix-avx2-detection.patch  | 22 +++++++++++++++++++
 2 files changed, 33 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/pygame-original/fix-avx2-detection.patch

diff --git a/pkgs/development/python-modules/pygame-original/default.nix b/pkgs/development/python-modules/pygame-original/default.nix
index f3c18549dfc7..9b471827d684 100644
--- a/pkgs/development/python-modules/pygame-original/default.nix
+++ b/pkgs/development/python-modules/pygame-original/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage rec {
 
     # https://github.com/pygame/pygame/pull/4651
     ./0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
+
+    # Fix AVX2 detection
+    ./fix-avx2-detection.patch
   ];
 
   postPatch = ''
@@ -109,9 +112,13 @@ buildPythonPackage rec {
     ${python.pythonOnBuildForHost.interpreter} buildconfig/config.py
   '';
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
-  };
+  env =
+    lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
+    }
+    // {
+      PYGAME_DETECT_AVX2 = "1";
+    };
 
   checkPhase = ''
     runHook preCheck
@@ -133,7 +140,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for games (original distribution)";
     homepage = "https://www.pygame.org/";
-    changelog = "https://github.com/pygame/pygame/releases/tag/${src.tag}";
+    changelog = "https://github.com/pygame/pygame/releases/tag/${version}";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/pygame-original/fix-avx2-detection.patch b/pkgs/development/python-modules/pygame-original/fix-avx2-detection.patch
new file mode 100644
index 000000000000..f38fd8dcaf2f
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/fix-avx2-detection.patch
@@ -0,0 +1,22 @@
+diff --git a/setup.py b/setup.py
+index fc9292b7..960e7404 100644
+--- a/setup.py
++++ b/setup.py
+@@ -76,7 +76,7 @@ import os
+ # just import these always and fail early if not present
+ from setuptools import setup
+ import distutils
+-
++from distutils import spawn as _distutils_spawn
+ 
+ if os.environ.get('PYGAME_DETECT_AVX2', '') != '':
+     import distutils.ccompiler
+@@ -123,7 +123,7 @@ if os.environ.get('PYGAME_DETECT_AVX2', '') != '':
+                     # filename is found, no need to search any further
+                     break
+ 
+-        distutils.ccompiler.spawn(cmd, dry_run=self.dry_run, **kwargs)
++        distutils.spawn.spawn(cmd, dry_run=self.dry_run, **kwargs)
+ 
+     distutils.ccompiler.CCompiler.__spawn = distutils.ccompiler.CCompiler.spawn
+     distutils.ccompiler.CCompiler.spawn = spawn
