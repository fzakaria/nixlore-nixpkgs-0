From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conky: migrate to by-name
Date: Sun, 22 Nov 2026 20:59:31 +0000
Message-ID: <591846.patch.38f0e0524a76@nixpkgs.nixlore.dev>
In-Reply-To: <591846@nixpkgs.nixlore.dev>
References: <591846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591846/commits/38f0e0524a76ff4a0a96ec232c956f11b0fe7c72
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conky/package.nix        | 205 +++++++++++++++++++++++
 pkgs/os-specific/linux/conky/default.nix | 205 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 205 insertions(+), 207 deletions(-)
 create mode 100644 pkgs/by-name/co/conky/package.nix
 delete mode 100644 pkgs/os-specific/linux/conky/default.nix

diff --git a/pkgs/by-name/co/conky/package.nix b/pkgs/by-name/co/conky/package.nix
new file mode 100644
index 000000000000..6a835504d3ee
--- /dev/null
+++ b/pkgs/by-name/co/conky/package.nix
@@ -0,0 +1,205 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  cmake,
+
+  # dependencies
+  glib,
+  libxfixes,
+  libxinerama,
+  catch2,
+  gperf,
+
+  # lib.optional features without extra dependencies
+  mpdSupport ? true,
+  ibmSupport ? true, # IBM/Lenovo notebooks
+
+  # lib.optional features with extra dependencies
+
+  docsSupport ? true,
+  buildPackages,
+  pandoc,
+  python3,
+
+  ncursesSupport ? true,
+  ncurses ? null,
+  x11Support ? true,
+  freetype,
+  libxft,
+  libxext,
+  libxi,
+  libx11,
+  libsm,
+  libice,
+  waylandSupport ? true,
+  pango,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xdamageSupport ? x11Support,
+  libxdamage ? null,
+  doubleBufferSupport ? x11Support,
+  imlib2Support ? x11Support,
+  imlib2 ? null,
+
+  luaSupport ? true,
+  lua5_5 ? null,
+  luaImlib2Support ? luaSupport && imlib2Support,
+  luaCairoSupport ? luaSupport && (x11Support || waylandSupport),
+  cairo ? null,
+  toluapp ? null,
+
+  wirelessSupport ? true,
+  wirelesstools ? null,
+  nvidiaSupport ? false,
+  libXNVCtrl ? null,
+  pulseSupport ? false,
+  libpulseaudio ? null,
+
+  curlSupport ? true,
+  curl ? null,
+  rssSupport ? curlSupport,
+  journalSupport ? true,
+  systemd ? null,
+  libxml2 ? null,
+
+  extrasSupport ? true,
+
+  versionCheckHook,
+  expat,
+}:
+let
+  lua = lua5_5;
+in
+assert docsSupport -> pandoc != null && python3 != null;
+
+assert ncursesSupport -> ncurses != null;
+
+assert xdamageSupport -> x11Support && libxdamage != null;
+assert imlib2Support -> x11Support && imlib2 != null;
+assert luaSupport -> lua != null;
+assert luaImlib2Support -> luaSupport && imlib2Support && toluapp != null;
+assert luaCairoSupport -> luaSupport && toluapp != null && cairo != null;
+
+assert wirelessSupport -> wirelesstools != null;
+assert nvidiaSupport -> libXNVCtrl != null;
+assert pulseSupport -> libpulseaudio != null;
+
+assert curlSupport -> curl != null;
+assert rssSupport -> curlSupport && libxml2 != null;
+assert journalSupport -> systemd != null;
+
+assert extrasSupport -> python3 != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "conky";
+  version = "1.25.5";
+
+  src = fetchFromGitHub {
+    owner = "brndnmtthws";
+    repo = "conky";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hcALqCI5rJyDgbbYXw3ndzr3smKktvHmj2s8ubYAbkI=";
+  };
+
+  # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
+  postPatch = ''
+    substituteInPlace cmake/ConkyPlatformChecks.cmake \
+      --replace-fail "pkg_get_variable(Wayland_SCANNER wayland-scanner wayland_scanner)" "set(Wayland_SCANNER ${lib.getExe buildPackages.wayland-scanner})"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gperf
+  ]
+  ++ lib.optional docsSupport pandoc
+  ++ lib.optional (docsSupport || extrasSupport) (
+    # Use buildPackages to work around https://github.com/NixOS/nixpkgs/issues/305858
+    buildPackages.python3.withPackages (ps: [
+      ps.jinja2
+      ps.pyyaml
+    ])
+  )
+  ++ lib.optional luaImlib2Support toluapp
+  ++ lib.optional luaCairoSupport toluapp;
+
+  buildInputs = [
+    glib
+    libxinerama
+  ]
+  ++ lib.optional ncursesSupport ncurses
+  ++ lib.optionals x11Support [
+    freetype
+    libxfixes
+    libice
+    libx11
+    libxext
+    libxi
+    libxft
+    libxfixes
+    libsm
+    expat
+  ]
+  ++ lib.optionals waylandSupport [
+    pango
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optional xdamageSupport libxdamage
+  ++ lib.optional imlib2Support imlib2
+  ++ lib.optional luaSupport lua
+  ++ lib.optional luaImlib2Support imlib2
+  ++ lib.optional luaCairoSupport cairo
+  ++ lib.optional wirelessSupport wirelesstools
+  ++ lib.optional curlSupport curl
+  ++ lib.optional rssSupport libxml2
+  ++ lib.optional nvidiaSupport libXNVCtrl
+  ++ lib.optional pulseSupport libpulseaudio
+  ++ lib.optional journalSupport systemd;
+
+  cmakeFlags = [
+    (lib.cmakeBool "REPRODUCIBLE_BUILD" true)
+    (lib.cmakeBool "RELEASE" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_EXTRAS" extrasSupport)
+    (lib.cmakeBool "BUILD_DOCS" docsSupport)
+    (lib.cmakeBool "BUILD_CURL" curlSupport)
+    (lib.cmakeBool "BUILD_IBM" ibmSupport)
+    (lib.cmakeBool "BUILD_IMLIB2" imlib2Support)
+    (lib.cmakeBool "BUILD_LUA_CAIRO" luaCairoSupport)
+    (lib.cmakeBool "BUILD_LUA_IMLIB2" luaImlib2Support)
+    (lib.cmakeBool "BUILD_MPD" mpdSupport)
+    (lib.cmakeBool "BUILD_NCURSES" ncursesSupport)
+    (lib.cmakeBool "BUILD_RSS" rssSupport)
+    (lib.cmakeBool "BUILD_X11" x11Support)
+    (lib.cmakeBool "BUILD_WAYLAND" waylandSupport)
+    (lib.cmakeBool "BUILD_XDAMAGE" xdamageSupport)
+    (lib.cmakeBool "BUILD_XDBE" doubleBufferSupport)
+    (lib.cmakeBool "BUILD_WLAN" wirelessSupport)
+    (lib.cmakeBool "BUILD_NVIDIA" nvidiaSupport)
+    (lib.cmakeBool "BUILD_PULSEAUDIO" pulseSupport)
+    (lib.cmakeBool "BUILD_JOURNAL" journalSupport)
+    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
+  ];
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://conky.cc";
+    changelog = "https://github.com/brndnmtthws/conky/releases/tag/${finalAttrs.src.tag}";
+    description = "Advanced, highly configurable system monitor based on torsmo";
+    mainProgram = "conky";
+    maintainers = [ lib.maintainers.guibert ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
deleted file mode 100644
index 6a835504d3ee..000000000000
--- a/pkgs/os-specific/linux/conky/default.nix
+++ /dev/null
@@ -1,205 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  cmake,
-
-  # dependencies
-  glib,
-  libxfixes,
-  libxinerama,
-  catch2,
-  gperf,
-
-  # lib.optional features without extra dependencies
-  mpdSupport ? true,
-  ibmSupport ? true, # IBM/Lenovo notebooks
-
-  # lib.optional features with extra dependencies
-
-  docsSupport ? true,
-  buildPackages,
-  pandoc,
-  python3,
-
-  ncursesSupport ? true,
-  ncurses ? null,
-  x11Support ? true,
-  freetype,
-  libxft,
-  libxext,
-  libxi,
-  libx11,
-  libsm,
-  libice,
-  waylandSupport ? true,
-  pango,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  xdamageSupport ? x11Support,
-  libxdamage ? null,
-  doubleBufferSupport ? x11Support,
-  imlib2Support ? x11Support,
-  imlib2 ? null,
-
-  luaSupport ? true,
-  lua5_5 ? null,
-  luaImlib2Support ? luaSupport && imlib2Support,
-  luaCairoSupport ? luaSupport && (x11Support || waylandSupport),
-  cairo ? null,
-  toluapp ? null,
-
-  wirelessSupport ? true,
-  wirelesstools ? null,
-  nvidiaSupport ? false,
-  libXNVCtrl ? null,
-  pulseSupport ? false,
-  libpulseaudio ? null,
-
-  curlSupport ? true,
-  curl ? null,
-  rssSupport ? curlSupport,
-  journalSupport ? true,
-  systemd ? null,
-  libxml2 ? null,
-
-  extrasSupport ? true,
-
-  versionCheckHook,
-  expat,
-}:
-let
-  lua = lua5_5;
-in
-assert docsSupport -> pandoc != null && python3 != null;
-
-assert ncursesSupport -> ncurses != null;
-
-assert xdamageSupport -> x11Support && libxdamage != null;
-assert imlib2Support -> x11Support && imlib2 != null;
-assert luaSupport -> lua != null;
-assert luaImlib2Support -> luaSupport && imlib2Support && toluapp != null;
-assert luaCairoSupport -> luaSupport && toluapp != null && cairo != null;
-
-assert wirelessSupport -> wirelesstools != null;
-assert nvidiaSupport -> libXNVCtrl != null;
-assert pulseSupport -> libpulseaudio != null;
-
-assert curlSupport -> curl != null;
-assert rssSupport -> curlSupport && libxml2 != null;
-assert journalSupport -> systemd != null;
-
-assert extrasSupport -> python3 != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "conky";
-  version = "1.25.5";
-
-  src = fetchFromGitHub {
-    owner = "brndnmtthws";
-    repo = "conky";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hcALqCI5rJyDgbbYXw3ndzr3smKktvHmj2s8ubYAbkI=";
-  };
-
-  # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
-  postPatch = ''
-    substituteInPlace cmake/ConkyPlatformChecks.cmake \
-      --replace-fail "pkg_get_variable(Wayland_SCANNER wayland-scanner wayland_scanner)" "set(Wayland_SCANNER ${lib.getExe buildPackages.wayland-scanner})"
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gperf
-  ]
-  ++ lib.optional docsSupport pandoc
-  ++ lib.optional (docsSupport || extrasSupport) (
-    # Use buildPackages to work around https://github.com/NixOS/nixpkgs/issues/305858
-    buildPackages.python3.withPackages (ps: [
-      ps.jinja2
-      ps.pyyaml
-    ])
-  )
-  ++ lib.optional luaImlib2Support toluapp
-  ++ lib.optional luaCairoSupport toluapp;
-
-  buildInputs = [
-    glib
-    libxinerama
-  ]
-  ++ lib.optional ncursesSupport ncurses
-  ++ lib.optionals x11Support [
-    freetype
-    libxfixes
-    libice
-    libx11
-    libxext
-    libxi
-    libxft
-    libxfixes
-    libsm
-    expat
-  ]
-  ++ lib.optionals waylandSupport [
-    pango
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optional xdamageSupport libxdamage
-  ++ lib.optional imlib2Support imlib2
-  ++ lib.optional luaSupport lua
-  ++ lib.optional luaImlib2Support imlib2
-  ++ lib.optional luaCairoSupport cairo
-  ++ lib.optional wirelessSupport wirelesstools
-  ++ lib.optional curlSupport curl
-  ++ lib.optional rssSupport libxml2
-  ++ lib.optional nvidiaSupport libXNVCtrl
-  ++ lib.optional pulseSupport libpulseaudio
-  ++ lib.optional journalSupport systemd;
-
-  cmakeFlags = [
-    (lib.cmakeBool "REPRODUCIBLE_BUILD" true)
-    (lib.cmakeBool "RELEASE" true)
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
-    (lib.cmakeBool "BUILD_EXTRAS" extrasSupport)
-    (lib.cmakeBool "BUILD_DOCS" docsSupport)
-    (lib.cmakeBool "BUILD_CURL" curlSupport)
-    (lib.cmakeBool "BUILD_IBM" ibmSupport)
-    (lib.cmakeBool "BUILD_IMLIB2" imlib2Support)
-    (lib.cmakeBool "BUILD_LUA_CAIRO" luaCairoSupport)
-    (lib.cmakeBool "BUILD_LUA_IMLIB2" luaImlib2Support)
-    (lib.cmakeBool "BUILD_MPD" mpdSupport)
-    (lib.cmakeBool "BUILD_NCURSES" ncursesSupport)
-    (lib.cmakeBool "BUILD_RSS" rssSupport)
-    (lib.cmakeBool "BUILD_X11" x11Support)
-    (lib.cmakeBool "BUILD_WAYLAND" waylandSupport)
-    (lib.cmakeBool "BUILD_XDAMAGE" xdamageSupport)
-    (lib.cmakeBool "BUILD_XDBE" doubleBufferSupport)
-    (lib.cmakeBool "BUILD_WLAN" wirelessSupport)
-    (lib.cmakeBool "BUILD_NVIDIA" nvidiaSupport)
-    (lib.cmakeBool "BUILD_PULSEAUDIO" pulseSupport)
-    (lib.cmakeBool "BUILD_JOURNAL" journalSupport)
-    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
-  ];
-
-  doCheck = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://conky.cc";
-    changelog = "https://github.com/brndnmtthws/conky/releases/tag/${finalAttrs.src.tag}";
-    description = "Advanced, highly configurable system monitor based on torsmo";
-    mainProgram = "conky";
-    maintainers = [ lib.maintainers.guibert ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35fce2984b63..aae2d54cf38b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7077,8 +7077,6 @@ with pkgs;
     enableExperimental = true;
   };
 
-  conky = callPackage ../os-specific/linux/conky { };
-
   # Darwin package set
   #
   # Even though this is a set of packages not single package, use `callPackage`
