From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] glfw2: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:48 +0000
Message-ID: <479415.patch.4504089807c6@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/4504089807c614384e602fef5be78b393d75540f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gl/glfw2/package.nix       | 45 +++++++++++++++++++++++++
 pkgs/development/libraries/glfw/2.x.nix | 45 -------------------------
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/gl/glfw2/package.nix
 delete mode 100644 pkgs/development/libraries/glfw/2.x.nix

diff --git a/pkgs/by-name/gl/glfw2/package.nix b/pkgs/by-name/gl/glfw2/package.nix
new file mode 100644
index 000000000000..3b96505771c5
--- /dev/null
+++ b/pkgs/by-name/gl/glfw2/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libGLU,
+  libGL,
+  libX11,
+  libXext,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glfw";
+  version = "2.7.9";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/glfw/glfw-${version}.tar.bz2";
+    sha256 = "17c2msdcb7pn3p8f83805h1c216bmdqnbn9hgzr1j8wnwjcpxx6i";
+  };
+
+  buildInputs = [
+    libGLU
+    libGL
+    libX11
+    libXext
+  ];
+
+  buildPhase = ''
+    make x11
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    make x11-dist-install PREFIX=$out
+    mv $out/lib/libglfw.so $out/lib/libglfw.so.2
+    ln -s libglfw.so.2 $out/lib/libglfw.so
+  '';
+
+  meta = {
+    description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
+    homepage = "https://glfw.sourceforge.net/";
+    license = lib.licenses.zlib;
+    maintainers = [ lib.maintainers.marcweber ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/glfw/2.x.nix b/pkgs/development/libraries/glfw/2.x.nix
deleted file mode 100644
index 3b96505771c5..000000000000
--- a/pkgs/development/libraries/glfw/2.x.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libGLU,
-  libGL,
-  libX11,
-  libXext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glfw";
-  version = "2.7.9";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/glfw/glfw-${version}.tar.bz2";
-    sha256 = "17c2msdcb7pn3p8f83805h1c216bmdqnbn9hgzr1j8wnwjcpxx6i";
-  };
-
-  buildInputs = [
-    libGLU
-    libGL
-    libX11
-    libXext
-  ];
-
-  buildPhase = ''
-    make x11
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    make x11-dist-install PREFIX=$out
-    mv $out/lib/libglfw.so $out/lib/libglfw.so.2
-    ln -s libglfw.so.2 $out/lib/libglfw.so
-  '';
-
-  meta = {
-    description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
-    homepage = "https://glfw.sourceforge.net/";
-    license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.marcweber ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eee72a7c99e3..99bc8fb952d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6811,7 +6811,6 @@ with pkgs;
   graphia = qt6Packages.callPackage ../applications/science/misc/graphia { };
 
   glfw = glfw3;
-  glfw2 = callPackage ../development/libraries/glfw/2.x.nix { };
 
   glfw3-minecraft = callPackage ../by-name/gl/glfw3/package.nix {
     withMinecraftPatch = true;
