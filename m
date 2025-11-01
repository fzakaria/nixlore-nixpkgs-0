From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glm_1_0_1: init
Date: Sat, 01 Nov 2025 15:17:54 +0000
Message-ID: <457562.patch.514f924995c8@nixpkgs.nixlore.dev>
In-Reply-To: <457562@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562/commits/514f924995c86b63096cb3ca580ea103159afdf1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glm/1_0_1.nix   | 15 +++++++
 pkgs/by-name/gl/glm/generic.nix | 72 +++++++++++++++++++++++++++++++++
 pkgs/by-name/gl/glm/package.nix | 65 +----------------------------
 pkgs/top-level/all-packages.nix |  2 +
 4 files changed, 91 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/gl/glm/1_0_1.nix
 create mode 100644 pkgs/by-name/gl/glm/generic.nix

diff --git a/pkgs/by-name/gl/glm/1_0_1.nix b/pkgs/by-name/gl/glm/1_0_1.nix
new file mode 100644
index 000000000000..68ecba82fa53
--- /dev/null
+++ b/pkgs/by-name/gl/glm/1_0_1.nix
@@ -0,0 +1,15 @@
+{
+  callPackage,
+  fetchFromGitHub,
+}:
+
+callPackage ./generic.nix rec {
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "g-truc";
+    repo = "glm";
+    rev = version;
+    sha256 = "sha256-GnGyzNRpzuguc3yYbEFtYLvG+KiCtRAktiN+NvbOICE=";
+  };
+}
diff --git a/pkgs/by-name/gl/glm/generic.nix b/pkgs/by-name/gl/glm/generic.nix
new file mode 100644
index 000000000000..f7d024ab81cb
--- /dev/null
+++ b/pkgs/by-name/gl/glm/generic.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+
+  version,
+  src,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glm";
+  inherit version src;
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  patches = lib.optionals stdenv.hostPlatform.isLinux [
+    # Remove when https://github.com/g-truc/glm/pull/1001 merged & in release.
+    # Relies on <endian.h>, Linux-specific
+    ./1001-glm-Fix-packing-on-BE.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  env.NIX_CFLAGS_COMPILE =
+    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
+    if (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") then
+      "-fno-ipa-modref"
+    # Fix compilation errors on darwin
+    else if (stdenv.cc.isClang) then
+      "-Wno-error"
+    else
+      "";
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    (lib.cmakeBool "BUILD_STATIC_LIBS" false)
+    (lib.cmakeBool "GLM_TEST_ENABLE" doCheck)
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    # Install pkg-config file
+    mkdir -p $out/lib/pkgconfig
+    substituteAll ${./glm.pc.in} $out/lib/pkgconfig/glm.pc
+
+    # Install docs
+    mkdir -p $doc/share/doc/glm
+    cp -rv ../doc/api $doc/share/doc/glm/html
+    cp -v ../doc/manual.pdf $doc/share/doc/glm
+  '';
+
+  meta = with lib; {
+    description = "OpenGL Mathematics library for C++";
+    longDescription = ''
+      OpenGL Mathematics (GLM) is a header only C++ mathematics library for
+      graphics software based on the OpenGL Shading Language (GLSL)
+      specification and released under the MIT license.
+    '';
+    homepage = "https://github.com/g-truc/glm";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    # https://github.com/g-truc/glm/issues/897 indicates that packing isn't implemented properly on non-LE.
+    # Patch from https://github.com/g-truc/glm/pull/1001 currently relies on Linux-only header.
+    broken = !stdenv.hostPlatform.isLittleEndian && !stdenv.hostPlatform.isLinux;
+    maintainers = with maintainers; [ smancill ];
+  };
+}
diff --git a/pkgs/by-name/gl/glm/package.nix b/pkgs/by-name/gl/glm/package.nix
index f5dd16d62101..298ad577aa2e 100644
--- a/pkgs/by-name/gl/glm/package.nix
+++ b/pkgs/by-name/gl/glm/package.nix
@@ -1,13 +1,10 @@
 {
-  lib,
-  stdenv,
+  callPackage,
   fetchFromGitHub,
-  cmake,
 }:
 
-stdenv.mkDerivation rec {
+callPackage ./generic.nix rec {
   version = "1.0.2";
-  pname = "glm";
 
   src = fetchFromGitHub {
     owner = "g-truc";
@@ -15,62 +12,4 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-2xKv1nO+OdwA0r+I9OZ+OCL9dJFg/LJsQfIvIF76vc0=";
   };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  patches = lib.optionals stdenv.hostPlatform.isLinux [
-    # Remove when https://github.com/g-truc/glm/pull/1001 merged & in release.
-    # Relies on <endian.h>, Linux-specific
-    ./1001-glm-Fix-packing-on-BE.patch
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  env.NIX_CFLAGS_COMPILE =
-    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
-    if (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") then
-      "-fno-ipa-modref"
-    # Fix compilation errors on darwin
-    else if (stdenv.cc.isClang) then
-      "-Wno-error"
-    else
-      "";
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
-    (lib.cmakeBool "BUILD_STATIC_LIBS" false)
-    (lib.cmakeBool "GLM_TEST_ENABLE" doCheck)
-  ];
-
-  doCheck = true;
-
-  postInstall = ''
-    # Install pkg-config file
-    mkdir -p $out/lib/pkgconfig
-    substituteAll ${./glm.pc.in} $out/lib/pkgconfig/glm.pc
-
-    # Install docs
-    mkdir -p $doc/share/doc/glm
-    cp -rv ../doc/api $doc/share/doc/glm/html
-    cp -v ../doc/manual.pdf $doc/share/doc/glm
-  '';
-
-  meta = with lib; {
-    description = "OpenGL Mathematics library for C++";
-    longDescription = ''
-      OpenGL Mathematics (GLM) is a header only C++ mathematics library for
-      graphics software based on the OpenGL Shading Language (GLSL)
-      specification and released under the MIT license.
-    '';
-    homepage = "https://github.com/g-truc/glm";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    # https://github.com/g-truc/glm/issues/897 indicates that packing isn't implemented properly on non-LE.
-    # Patch from https://github.com/g-truc/glm/pull/1001 currently relies on Linux-only header.
-    broken = !stdenv.hostPlatform.isLittleEndian && !stdenv.hostPlatform.isLinux;
-    maintainers = with maintainers; [ smancill ];
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03db0bc700ce..d48c9539019e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1659,6 +1659,8 @@ with pkgs;
 
   glances = python3Packages.callPackage ../applications/system/glances { };
 
+  glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
+
   go2tv-lite = go2tv.override { withGui = false; };
 
   guglielmo = libsForQt5.callPackage ../applications/radio/guglielmo { };
