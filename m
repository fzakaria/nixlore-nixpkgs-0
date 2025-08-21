From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] golly: move to by-name
Date: Thu, 21 Aug 2025 16:51:25 +0000
Message-ID: <435614.patch.ccdc27d78cad@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/ccdc27d78cad18e5cd5fee8e65656d67b555c631
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/golly/default.nix            | 94 -------------------
 pkgs/by-name/go/golly/package.nix             | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 94 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/golly/default.nix
 create mode 100644 pkgs/by-name/go/golly/package.nix

diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
deleted file mode 100644
index b45a945fec46..000000000000
--- a/pkgs/applications/science/misc/golly/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  wrapGAppsHook3,
-  wxGTK,
-  python3,
-  zlib,
-  libGLU,
-  libGL,
-  libX11,
-  SDL2,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "golly";
-  version = "4.3";
-
-  src = fetchurl {
-    hash = "sha256-UdJHgGPn7FDN4rYTgfPBAoYE5FGC43TP8OFBmYIqCB0=";
-    url = "mirror://sourceforge/project/golly/golly/golly-${finalAttrs.version}/golly-${finalAttrs.version}-src.tar.gz";
-  };
-
-  buildInputs = [
-    wxGTK
-    python3
-    zlib
-    libGLU
-    libGL
-    libX11
-    SDL2
-  ];
-
-  nativeBuildInputs = [
-    (python3.withPackages (ps: [ ps.setuptools ]))
-    wrapGAppsHook3
-  ];
-
-  # fails nondeterministically on darwin
-  enableParallelBuilding = false;
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */gui-wx)
-  '';
-
-  postPatch = ''
-    substituteInPlace wxprefs.cpp \
-      --replace-fail 'PYTHON_SHLIB' '${python3}/lib/libpython3.so'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace makefile-gtk \
-      --replace-fail '-Wl,--as-needed' "" \
-      --replace-fail '-lGL ' "" \
-      --replace-fail '-lGLU' ""
-  '';
-
-  makeFlags = [
-    "-f"
-    "makefile-gtk"
-    "ENABLE_SOUND=1"
-    "GOLLYDIR=${placeholder "out"}/share/golly"
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CXX=${stdenv.cc.targetPrefix}c++"
-    "CXXC=${stdenv.cc.targetPrefix}c++"
-    "LD=${stdenv.cc.targetPrefix}c++"
-    "WX_CONFIG=${lib.getExe' (lib.getDev wxGTK) "wx-config"}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin"
-    cp ../golly ../bgolly "$out/bin"
-
-    mkdir -p "$out/share/doc/golly/"
-    cp ../docs/*  "$out/share/doc/golly/"
-
-    mkdir -p "$out/share/golly"
-    cp -r ../{Help,Patterns,Scripts,Rules} "$out/share/golly"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Cellular automata simulation program";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      siraben
-    ];
-    platforms = lib.platforms.unix;
-    homepage = "https://golly.sourceforge.io/";
-    downloadPage = "https://sourceforge.net/projects/golly/files/golly";
-  };
-})
diff --git a/pkgs/by-name/go/golly/package.nix b/pkgs/by-name/go/golly/package.nix
new file mode 100644
index 000000000000..1388a41d10b8
--- /dev/null
+++ b/pkgs/by-name/go/golly/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook3,
+  wxGTK32,
+  python3,
+  zlib,
+  libGLU,
+  libGL,
+  libX11,
+  SDL2,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "golly";
+  version = "4.3";
+
+  src = fetchurl {
+    hash = "sha256-UdJHgGPn7FDN4rYTgfPBAoYE5FGC43TP8OFBmYIqCB0=";
+    url = "mirror://sourceforge/project/golly/golly/golly-${finalAttrs.version}/golly-${finalAttrs.version}-src.tar.gz";
+  };
+
+  buildInputs = [
+    wxGTK32
+    python3
+    zlib
+    libGLU
+    libGL
+    libX11
+    SDL2
+  ];
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.setuptools ]))
+    wrapGAppsHook3
+  ];
+
+  # fails nondeterministically on darwin
+  enableParallelBuilding = false;
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */gui-wx)
+  '';
+
+  postPatch = ''
+    substituteInPlace wxprefs.cpp \
+      --replace-fail 'PYTHON_SHLIB' '${python3}/lib/libpython3.so'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace makefile-gtk \
+      --replace-fail '-Wl,--as-needed' "" \
+      --replace-fail '-lGL ' "" \
+      --replace-fail '-lGLU' ""
+  '';
+
+  makeFlags = [
+    "-f"
+    "makefile-gtk"
+    "ENABLE_SOUND=1"
+    "GOLLYDIR=${placeholder "out"}/share/golly"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "CXXC=${stdenv.cc.targetPrefix}c++"
+    "LD=${stdenv.cc.targetPrefix}c++"
+    "WX_CONFIG=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp ../golly ../bgolly "$out/bin"
+
+    mkdir -p "$out/share/doc/golly/"
+    cp ../docs/*  "$out/share/doc/golly/"
+
+    mkdir -p "$out/share/golly"
+    cp -r ../{Help,Patterns,Scripts,Rules} "$out/share/golly"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cellular automata simulation program";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      raskin
+      siraben
+    ];
+    platforms = lib.platforms.unix;
+    homepage = "https://golly.sourceforge.io/";
+    downloadPage = "https://sourceforge.net/projects/golly/files/golly";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 843981ca7e6b..a39f82402cec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15260,10 +15260,6 @@ with pkgs;
 
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates { };
 
-  golly = callPackage ../applications/science/misc/golly {
-    wxGTK = wxGTK32;
-  };
-
   megam = callPackage ../applications/science/misc/megam {
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
