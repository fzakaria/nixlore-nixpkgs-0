From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmlgui: migrate to by-name
Date: Fri, 20 Feb 2026 17:28:47 +0000
Message-ID: <492532.patch.738d9d4b2430@nixpkgs.nixlore.dev>
In-Reply-To: <492532@nixpkgs.nixlore.dev>
References: <492532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492532/commits/738d9d4b243005084abf72e59c4c6dd49134350a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mmlgui/default.nix |  97 -------------------
 pkgs/by-name/mm/mmlgui/package.nix         | 105 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  10 --
 3 files changed, 105 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/applications/audio/mmlgui/default.nix
 create mode 100644 pkgs/by-name/mm/mmlgui/package.nix

diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
deleted file mode 100644
index 40ef6fa5ae23..000000000000
--- a/pkgs/applications/audio/mmlgui/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  pkg-config,
-  glfw,
-  libvgm,
-  libx11,
-  libxau,
-  libxdmcp,
-  cppunit,
-}:
-
-stdenv.mkDerivation {
-  pname = "mmlgui";
-  version = "210420-preview-unstable-2026-01-09";
-
-  src = fetchFromGitHub {
-    owner = "superctr";
-    repo = "mmlgui";
-    rev = "9803a154c5fdbe6e88956e391ea0d5c4eae18cdc";
-    fetchSubmodules = true;
-    hash = "sha256-3HMSVSgqusIhFf7jheyC2ytoJqSsJA8yYUnhxvdteq0=";
-  };
-
-  postPatch = ''
-    # Actually wants pkgconf but that seems abit broken:
-    # https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1055943897
-    # Removing a pkgconf-specific option makes it work with pkg-config
-    substituteInPlace libvgm.mak \
-      --replace '--with-path=/usr/local/lib/pkgconfig' ""
-
-    # Use correct pkg-config
-    substituteInPlace {imgui,libvgm}.mak \
-      --replace 'pkg-config' "\''$(PKG_CONFIG)"
-
-    # Don't force building tests
-    substituteInPlace Makefile \
-      --replace 'all: $(MMLGUI_BIN) test' 'all: $(MMLGUI_BIN)'
-
-    # Breaking change in libvgm
-    substituteInPlace src/emu_player.cpp \
-      --replace 'Resmpl_SetVals(&resmpl, 0xff' 'Resmpl_SetVals(&resmpl, RSMODE_LINEAR'
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    glfw
-    libvgm
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    libxau
-    libxdmcp
-  ];
-
-  checkInputs = [
-    cppunit
-  ];
-
-  makeFlags = [
-    "RELEASE=1"
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 {,$out/}bin/mmlgui
-    mkdir -p $out/share/ctrmml
-    mv ctrmml/sample $out/share/ctrmml/
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/superctr/mmlgui.git";
-  };
-
-  meta = {
-    homepage = "https://github.com/superctr/mmlgui";
-    description = "MML (Music Macro Language) editor and compiler GUI, powered by the ctrmml framework";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = lib.platforms.all;
-    mainProgram = "mmlgui";
-  };
-}
diff --git a/pkgs/by-name/mm/mmlgui/package.nix b/pkgs/by-name/mm/mmlgui/package.nix
new file mode 100644
index 000000000000..de5ce783d116
--- /dev/null
+++ b/pkgs/by-name/mm/mmlgui/package.nix
@@ -0,0 +1,105 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  pkg-config,
+  glfw,
+  libvgm,
+  libx11,
+  libxau,
+  libxdmcp,
+  cppunit,
+}:
+let
+  libvgm' = libvgm.override {
+    withAllEmulators = false;
+    emulators = [
+      "_PRESET_SMD"
+    ];
+    enableLibplayer = false;
+  };
+in
+stdenv.mkDerivation {
+  pname = "mmlgui";
+  version = "210420-preview-unstable-2026-01-09";
+
+  src = fetchFromGitHub {
+    owner = "superctr";
+    repo = "mmlgui";
+    rev = "9803a154c5fdbe6e88956e391ea0d5c4eae18cdc";
+    fetchSubmodules = true;
+    hash = "sha256-3HMSVSgqusIhFf7jheyC2ytoJqSsJA8yYUnhxvdteq0=";
+  };
+
+  postPatch = ''
+    # Actually wants pkgconf but that seems abit broken:
+    # https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1055943897
+    # Removing a pkgconf-specific option makes it work with pkg-config
+    substituteInPlace libvgm.mak \
+      --replace '--with-path=/usr/local/lib/pkgconfig' ""
+
+    # Use correct pkg-config
+    substituteInPlace {imgui,libvgm}.mak \
+      --replace 'pkg-config' "\''$(PKG_CONFIG)"
+
+    # Don't force building tests
+    substituteInPlace Makefile \
+      --replace 'all: $(MMLGUI_BIN) test' 'all: $(MMLGUI_BIN)'
+
+    # Breaking change in libvgm
+    substituteInPlace src/emu_player.cpp \
+      --replace 'Resmpl_SetVals(&resmpl, 0xff' 'Resmpl_SetVals(&resmpl, RSMODE_LINEAR'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    glfw
+    libvgm'
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxau
+    libxdmcp
+  ];
+
+  checkInputs = [
+    cppunit
+  ];
+
+  makeFlags = [
+    "RELEASE=1"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 {,$out/}bin/mmlgui
+    mkdir -p $out/share/ctrmml
+    mv ctrmml/sample $out/share/ctrmml/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/superctr/mmlgui.git";
+  };
+
+  meta = {
+    homepage = "https://github.com/superctr/mmlgui";
+    description = "MML (Music Macro Language) editor and compiler GUI, powered by the ctrmml framework";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
+    mainProgram = "mmlgui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c710b9473bd4..7b41f18db0ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10320,16 +10320,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  mmlgui = callPackage ../applications/audio/mmlgui {
-    libvgm = libvgm.override {
-      withAllEmulators = false;
-      emulators = [
-        "_PRESET_SMD"
-      ];
-      enableLibplayer = false;
-    };
-  };
-
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
   };
