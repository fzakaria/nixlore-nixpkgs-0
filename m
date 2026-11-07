From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wibo: migrate to by-name
Date: Sat, 07 Nov 2026 18:37:04 +0000
Message-ID: <584633.patch.cb896d0a7db7@nixpkgs.nixlore.dev>
In-Reply-To: <584633@nixpkgs.nixlore.dev>
References: <584633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584633/commits/cb896d0a7db73ff4825a5738ed1fd3da85fe3d6e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wibo/default.nix | 59 ------------------
 pkgs/by-name/wi/wibo/package.nix             | 64 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 64 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/emulators/wibo/default.nix
 create mode 100644 pkgs/by-name/wi/wibo/package.nix

diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
deleted file mode 100644
index 7a5b0ad8e937..000000000000
--- a/pkgs/applications/emulators/wibo/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchzip,
-  srcOnly,
-  cmake,
-  unzip,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wibo";
-  version = "0.6.14";
-
-  src = fetchFromGitHub {
-    owner = "decompals";
-    repo = "wibo";
-    rev = finalAttrs.version;
-    hash = "sha256-6YcraHBFWmm8TBfuFHbM9jGvUm9KvTOplJrFSTQkt70=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    unzip
-  ];
-
-  doCheck = false;
-  # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
-  checkPhase =
-    let
-      gc = srcOnly {
-        name = "GC_WII_COMPILERS";
-        src = fetchzip {
-          url = "https://files.decomp.dev/compilers_20230715.zip";
-          hash = "sha256-IX3byvEUVJB6Rmc+NqO9ZNt1jl95nQpEIqxbHI+uUio=";
-          stripRoot = false;
-        };
-        meta.license = lib.licenses.unfree;
-      };
-    in
-    lib.optionalString finalAttrs.finalPackage.doCheck ''
-      MWCIncludes=../test ./wibo ${gc}/GC/2.7/mwcceppc.exe -c ../test/test.c
-      file test.o | grep "ELF 32-bit"
-    '';
-
-  meta = {
-    description = "Quick-and-dirty wrapper to run 32-bit windows EXEs on linux";
-    longDescription = ''
-      A minimal, low-fuss wrapper that can run really simple command-line
-      32-bit Windows binaries on Linux - with less faff and less dependencies
-      than WINE.
-    '';
-    homepage = "https://github.com/decompals/WiBo";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ r-burns ];
-    platforms = [ "i686-linux" ];
-    mainProgram = "wibo";
-  };
-})
diff --git a/pkgs/by-name/wi/wibo/package.nix b/pkgs/by-name/wi/wibo/package.nix
new file mode 100644
index 000000000000..6d8e78f9c6fb
--- /dev/null
+++ b/pkgs/by-name/wi/wibo/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  pkgsi686Linux,
+}:
+
+let
+  inherit (pkgsi686Linux)
+    cmake
+    fetchFromGitHub
+    fetchzip
+    srcOnly
+    stdenv
+    unzip
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wibo";
+  version = "0.6.14";
+
+  src = fetchFromGitHub {
+    owner = "decompals";
+    repo = "wibo";
+    rev = finalAttrs.version;
+    hash = "sha256-6YcraHBFWmm8TBfuFHbM9jGvUm9KvTOplJrFSTQkt70=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    unzip
+  ];
+
+  doCheck = false;
+  # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
+  checkPhase =
+    let
+      gc = srcOnly {
+        name = "GC_WII_COMPILERS";
+        src = fetchzip {
+          url = "https://files.decomp.dev/compilers_20230715.zip";
+          hash = "sha256-IX3byvEUVJB6Rmc+NqO9ZNt1jl95nQpEIqxbHI+uUio=";
+          stripRoot = false;
+        };
+        meta.license = lib.licenses.unfree;
+      };
+    in
+    lib.optionalString finalAttrs.finalPackage.doCheck ''
+      MWCIncludes=../test ./wibo ${gc}/GC/2.7/mwcceppc.exe -c ../test/test.c
+      file test.o | grep "ELF 32-bit"
+    '';
+
+  meta = {
+    description = "Quick-and-dirty wrapper to run 32-bit windows EXEs on linux";
+    longDescription = ''
+      A minimal, low-fuss wrapper that can run really simple command-line
+      32-bit Windows binaries on Linux - with less faff and less dependencies
+      than WINE.
+    '';
+    homepage = "https://github.com/decompals/WiBo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ r-burns ];
+    platforms = [ "i686-linux" ];
+    mainProgram = "wibo";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1e7fa91635f..9d888f12986d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10164,8 +10164,6 @@ with pkgs;
 
   py-wacz = with python3Packages; toPythonApplication wacz;
 
-  wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
-
   winePackagesFor = wineBuild: callPackage ./wine-packages.nix { inherit wineBuild; };
 
   winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
