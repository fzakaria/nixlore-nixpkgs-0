From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csfml_2: init at 2.6.1 (ex csfml)
Date: Fri, 23 Jan 2026 21:14:20 +0000
Message-ID: <483183.patch.6cb5e1e46164@nixpkgs.nixlore.dev>
In-Reply-To: <483183@nixpkgs.nixlore.dev>
References: <483183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483183/commits/6cb5e1e461644b3274c1959476cc445a08d3bfdf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csfml/package.nix   | 47 -----------------------------
 pkgs/by-name/cs/csfml_2/package.nix | 47 +++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/cs/csfml/package.nix
 create mode 100644 pkgs/by-name/cs/csfml_2/package.nix

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
deleted file mode 100644
index 0011871c2bb7..000000000000
--- a/pkgs/by-name/cs/csfml/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  sfml_2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "csfml";
-  version = "2.6.1";
-
-  src = fetchFromGitHub {
-    owner = "SFML";
-    repo = "CSFML";
-    tag = finalAttrs.version;
-    hash = "sha256-ECt0ySDpYWF0zuDBSnQzDwUm4Xj4z1+XSC55D6yivac=";
-  };
-
-  # Fix incorrect path joining in cmake
-  # https://github.com/NixOS/nixpkgs/issues/144170
-  postPatch = ''
-    substituteInPlace tools/pkg-config/csfml-*.pc.in \
-      --replace-fail \
-        'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' \
-        "libdir=@CMAKE_INSTALL_FULL_LIBDIR@"
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ sfml_2 ];
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${sfml_2}/share/SFML/cmake/Modules/")
-  ];
-
-  meta = {
-    homepage = "https://www.sfml-dev.org/";
-    description = "Simple and fast multimedia library";
-    longDescription = ''
-      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
-      It provides access to windowing, graphics, audio and network.
-      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
-    '';
-    license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.jpdoyle ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/cs/csfml_2/package.nix b/pkgs/by-name/cs/csfml_2/package.nix
new file mode 100644
index 000000000000..0011871c2bb7
--- /dev/null
+++ b/pkgs/by-name/cs/csfml_2/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  sfml_2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csfml";
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "SFML";
+    repo = "CSFML";
+    tag = finalAttrs.version;
+    hash = "sha256-ECt0ySDpYWF0zuDBSnQzDwUm4Xj4z1+XSC55D6yivac=";
+  };
+
+  # Fix incorrect path joining in cmake
+  # https://github.com/NixOS/nixpkgs/issues/144170
+  postPatch = ''
+    substituteInPlace tools/pkg-config/csfml-*.pc.in \
+      --replace-fail \
+        'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' \
+        "libdir=@CMAKE_INSTALL_FULL_LIBDIR@"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ sfml_2 ];
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${sfml_2}/share/SFML/cmake/Modules/")
+  ];
+
+  meta = {
+    homepage = "https://www.sfml-dev.org/";
+    description = "Simple and fast multimedia library";
+    longDescription = ''
+      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
+      It provides access to windowing, graphics, audio and network.
+      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
+    '';
+    license = lib.licenses.zlib;
+    maintainers = [ lib.maintainers.jpdoyle ];
+    platforms = lib.platforms.linux;
+  };
+})
