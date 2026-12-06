From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nestopia-ue: rename to nestopia
Date: Sun, 06 Dec 2026 11:00:42 +0000
Message-ID: <598279.patch.34eb2ce0f2fe@nixpkgs.nixlore.dev>
In-Reply-To: <598279@nixpkgs.nixlore.dev>
References: <598279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598279/commits/34eb2ce0f2fe0d97f782b1633da879172c777f74
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/nestopia-ue/jg.nix      | 33 ----------
 pkgs/by-name/ne/nestopia-ue/package.nix | 84 -------------------------
 pkgs/by-name/ne/nestopia/jg.nix         | 33 ++++++++++
 pkgs/by-name/ne/nestopia/package.nix    | 84 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 5 files changed, 118 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nestopia-ue/jg.nix
 delete mode 100644 pkgs/by-name/ne/nestopia-ue/package.nix
 create mode 100644 pkgs/by-name/ne/nestopia/jg.nix
 create mode 100644 pkgs/by-name/ne/nestopia/package.nix

diff --git a/pkgs/by-name/ne/nestopia-ue/jg.nix b/pkgs/by-name/ne/nestopia-ue/jg.nix
deleted file mode 100644
index de709b11f1e4..000000000000
--- a/pkgs/by-name/ne/nestopia-ue/jg.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitLab,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "jg";
-  version = "2.0.0";
-
-  src = fetchFromGitLab {
-    owner = "jgemu";
-    repo = "jg";
-    tag = finalAttrs.version;
-    hash = "sha256-tBZQlMprO1JguavOJAM8oR27D7pwkrmxWUNzRd1O9x4=";
-  };
-
-  __structuredAttrs = true;
-
-  # Header-only: the Makefile only has an install target.
-  dontBuild = true;
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = {
-    description = "Jolly Good API, a plugin API for emulators";
-    homepage = "https://gitlab.com/jgemu/jg";
-    changelog = "https://gitlab.com/jgemu/jg/-/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ iedame ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ne/nestopia-ue/package.nix b/pkgs/by-name/ne/nestopia-ue/package.nix
deleted file mode 100644
index 418001d47a1a..000000000000
--- a/pkgs/by-name/ne/nestopia-ue/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchFromGitLab,
-  cmake,
-  libarchive,
-  libepoxy,
-  pkg-config,
-  qt6,
-  sdl3,
-  speexdsp,
-}:
-
-let
-  # Jolly Good API headers, only needed to build.
-  jg = callPackage ./jg.nix { };
-
-  # QTea frontend; it only supports building statically against one core.
-  qtea = fetchFromGitLab {
-    owner = "jgemu";
-    repo = "qtea";
-    tag = "0.1.2";
-    hash = "sha256-gWvVjnTDfVH5Rsjtb4jca0p9iTllXJemrxJwi0zcagc=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nestopia";
-  version = "2.0.0";
-
-  src = fetchFromGitLab {
-    owner = "jgemu";
-    repo = "nestopia";
-    tag = finalAttrs.version;
-    hash = "sha256-ZttOR2UUl0Ht0e7q670k7gtf+2eUzNItXbEBzIccPpo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    jg
-    libarchive
-    libepoxy
-    qt6.qtbase
-    sdl3
-    speexdsp
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  postUnpack = ''
-    cp -r ${qtea} $sourceRoot/qtea
-  '';
-
-  cmakeDir = "../qtea";
-
-  preConfigure = ''
-    # QTea links the core statically from its build directory.
-    make -j$NIX_BUILD_CORES ENABLE_STATIC_JG=1 DISABLE_MODULE=1
-    appendToVar cmakeFlags "-DQTEA_CORE_DIR=$PWD/nestopia"
-  '';
-
-  passthru = {
-    inherit jg;
-  };
-
-  meta = {
-    homepage = "http://0ldsk00l.ca/nestopia/";
-    description = "Cross-platform Nestopia emulator core with a GUI";
-    changelog = "https://gitlab.com/jgemu/nestopia/-/blob/${finalAttrs.version}/ChangeLog";
-    license = with lib.licenses; [
-      gpl2Plus
-      bsd3 # QTea
-    ];
-    mainProgram = "nestopia";
-    maintainers = with lib.maintainers; [ iedame ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ne/nestopia/jg.nix b/pkgs/by-name/ne/nestopia/jg.nix
new file mode 100644
index 000000000000..de709b11f1e4
--- /dev/null
+++ b/pkgs/by-name/ne/nestopia/jg.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jg";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "jgemu";
+    repo = "jg";
+    tag = finalAttrs.version;
+    hash = "sha256-tBZQlMprO1JguavOJAM8oR27D7pwkrmxWUNzRd1O9x4=";
+  };
+
+  __structuredAttrs = true;
+
+  # Header-only: the Makefile only has an install target.
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Jolly Good API, a plugin API for emulators";
+    homepage = "https://gitlab.com/jgemu/jg";
+    changelog = "https://gitlab.com/jgemu/jg/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ne/nestopia/package.nix b/pkgs/by-name/ne/nestopia/package.nix
new file mode 100644
index 000000000000..418001d47a1a
--- /dev/null
+++ b/pkgs/by-name/ne/nestopia/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitLab,
+  cmake,
+  libarchive,
+  libepoxy,
+  pkg-config,
+  qt6,
+  sdl3,
+  speexdsp,
+}:
+
+let
+  # Jolly Good API headers, only needed to build.
+  jg = callPackage ./jg.nix { };
+
+  # QTea frontend; it only supports building statically against one core.
+  qtea = fetchFromGitLab {
+    owner = "jgemu";
+    repo = "qtea";
+    tag = "0.1.2";
+    hash = "sha256-gWvVjnTDfVH5Rsjtb4jca0p9iTllXJemrxJwi0zcagc=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nestopia";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "jgemu";
+    repo = "nestopia";
+    tag = finalAttrs.version;
+    hash = "sha256-ZttOR2UUl0Ht0e7q670k7gtf+2eUzNItXbEBzIccPpo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    jg
+    libarchive
+    libepoxy
+    qt6.qtbase
+    sdl3
+    speexdsp
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postUnpack = ''
+    cp -r ${qtea} $sourceRoot/qtea
+  '';
+
+  cmakeDir = "../qtea";
+
+  preConfigure = ''
+    # QTea links the core statically from its build directory.
+    make -j$NIX_BUILD_CORES ENABLE_STATIC_JG=1 DISABLE_MODULE=1
+    appendToVar cmakeFlags "-DQTEA_CORE_DIR=$PWD/nestopia"
+  '';
+
+  passthru = {
+    inherit jg;
+  };
+
+  meta = {
+    homepage = "http://0ldsk00l.ca/nestopia/";
+    description = "Cross-platform Nestopia emulator core with a GUI";
+    changelog = "https://gitlab.com/jgemu/nestopia/-/blob/${finalAttrs.version}/ChangeLog";
+    license = with lib.licenses; [
+      gpl2Plus
+      bsd3 # QTea
+    ];
+    mainProgram = "nestopia";
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00b9ed785762..675efef3894d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1965,6 +1965,7 @@ mapAliases {
   neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01
   neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
   neofetch = throw "'neofetch' has been removed because it was unmaintained upstream. Consider using the updated fork 'neowofetch' provided by the 'hyfetch' package or the alternative 'fastfetch' instead."; # Added 2026-03-02
+  nestopia-ue = warnAlias "'nestopia-ue' has been renamed to 'nestopia'" nestopia; # Added 2026-12-06
   netbox_4_1 = throw "netbox 4.1 series has been removed as it was EOL"; # Added 2025-10-14
   netbox_4_2 = throw "netbox 4.2 series has been removed as it was EOL"; # Added 2026-08-24
   netbox_4_3 = throw "netbox 4.3 series has been removed as it was EOL"; # Added 2026-08-24
