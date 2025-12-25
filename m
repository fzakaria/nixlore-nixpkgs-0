From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xwayland: move to pkgs/by-name
Date: Thu, 25 Dec 2025 15:41:36 +0000
Message-ID: <474137.patch.647f53e7279e@nixpkgs.nixlore.dev>
In-Reply-To: <474137@nixpkgs.nixlore.dev>
References: <474137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474137/commits/647f53e7279edd5d10a5216d23868ce3ea5e8b73
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland/package.nix | 146 +++++++++++++++++++++++++++
 pkgs/servers/x11/xorg/xwayland.nix   | 146 ---------------------------
 pkgs/top-level/all-packages.nix      |   2 -
 3 files changed, 146 insertions(+), 148 deletions(-)
 create mode 100644 pkgs/by-name/xw/xwayland/package.nix
 delete mode 100644 pkgs/servers/x11/xorg/xwayland.nix

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
new file mode 100644
index 000000000000..e9771299d6c0
--- /dev/null
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -0,0 +1,146 @@
+{
+  dri-pkgconfig-stub,
+  egl-wayland,
+  bash,
+  libepoxy,
+  fetchurl,
+  fontutil,
+  lib,
+  libdecor,
+  libgbm,
+  libei,
+  libGL,
+  libGLU,
+  libX11,
+  libXau,
+  libXaw,
+  libXdmcp,
+  libXext,
+  libXfixes,
+  libXfont2,
+  libXmu,
+  libXpm,
+  libXrender,
+  libXres,
+  libXt,
+  libdrm,
+  libtirpc,
+  # Disable withLibunwind as LLVM's libunwind will conflict and does not support the right symbols.
+  withLibunwind ? !(stdenv.hostPlatform.useLLVM or false),
+  libunwind,
+  libxcb,
+  libxkbfile,
+  libxshmfence,
+  libxcvt,
+  mesa-gl-headers,
+  meson,
+  ninja,
+  openssl,
+  pkg-config,
+  pixman,
+  stdenv,
+  systemd,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xkbcomp,
+  xkeyboard_config,
+  xorgproto,
+  xtrans,
+  zlib,
+  defaultFontPath ? "",
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xwayland";
+  version = "24.1.9";
+
+  src = fetchurl {
+    url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
+    hash = "sha256-8pevJ6hFCNubgNHLvMacOAHaOOtkxy87W1D1gkWa/dA=";
+  };
+
+  postPatch = ''
+    substituteInPlace os/utils.c \
+      --replace-fail '/bin/sh' '${lib.getExe' bash "sh"}'
+  '';
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    wayland-scanner
+  ];
+  buildInputs = [
+    dri-pkgconfig-stub
+    egl-wayland
+    libdecor
+    libgbm
+    libepoxy
+    libei
+    fontutil
+    libGL
+    libGLU
+    libX11
+    libXau
+    libXaw
+    libXdmcp
+    libXext
+    libXfixes
+    libXfont2
+    libXmu
+    libXpm
+    libXrender
+    libXres
+    libXt
+    libdrm
+    libtirpc
+    libxcb
+    libxkbfile
+    libxshmfence
+    libxcvt
+    mesa-gl-headers
+    openssl
+    pixman
+    systemd
+    wayland
+    wayland-protocols
+    xkbcomp
+    xorgproto
+    xtrans
+    zlib
+  ]
+  ++ lib.optionals withLibunwind [
+    libunwind
+  ];
+  mesonFlags = [
+    (lib.mesonBool "xcsecurity" true)
+    (lib.mesonOption "default_font_path" defaultFontPath)
+    (lib.mesonOption "xkb_bin_dir" "${xkbcomp}/bin")
+    (lib.mesonOption "xkb_dir" "${xkeyboard_config}/etc/X11/xkb")
+    (lib.mesonOption "xkb_output_dir" "${placeholder "out"}/share/X11/xkb/compiled")
+    (lib.mesonBool "libunwind" withLibunwind)
+  ];
+
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "https://gitlab.freedesktop.org/xorg/xserver.git";
+    rev-prefix = "xwayland-";
+  };
+
+  meta = {
+    description = "X server for interfacing X11 apps with the Wayland protocol";
+    homepage = "https://wayland.freedesktop.org/xserver.html";
+    license = lib.licenses.mit;
+    mainProgram = "Xwayland";
+    maintainers = with lib.maintainers; [
+      emantor
+      k900
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
deleted file mode 100644
index e9771299d6c0..000000000000
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  dri-pkgconfig-stub,
-  egl-wayland,
-  bash,
-  libepoxy,
-  fetchurl,
-  fontutil,
-  lib,
-  libdecor,
-  libgbm,
-  libei,
-  libGL,
-  libGLU,
-  libX11,
-  libXau,
-  libXaw,
-  libXdmcp,
-  libXext,
-  libXfixes,
-  libXfont2,
-  libXmu,
-  libXpm,
-  libXrender,
-  libXres,
-  libXt,
-  libdrm,
-  libtirpc,
-  # Disable withLibunwind as LLVM's libunwind will conflict and does not support the right symbols.
-  withLibunwind ? !(stdenv.hostPlatform.useLLVM or false),
-  libunwind,
-  libxcb,
-  libxkbfile,
-  libxshmfence,
-  libxcvt,
-  mesa-gl-headers,
-  meson,
-  ninja,
-  openssl,
-  pkg-config,
-  pixman,
-  stdenv,
-  systemd,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  xkbcomp,
-  xkeyboard_config,
-  xorgproto,
-  xtrans,
-  zlib,
-  defaultFontPath ? "",
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xwayland";
-  version = "24.1.9";
-
-  src = fetchurl {
-    url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
-    hash = "sha256-8pevJ6hFCNubgNHLvMacOAHaOOtkxy87W1D1gkWa/dA=";
-  };
-
-  postPatch = ''
-    substituteInPlace os/utils.c \
-      --replace-fail '/bin/sh' '${lib.getExe' bash "sh"}'
-  '';
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    wayland-scanner
-  ];
-  buildInputs = [
-    dri-pkgconfig-stub
-    egl-wayland
-    libdecor
-    libgbm
-    libepoxy
-    libei
-    fontutil
-    libGL
-    libGLU
-    libX11
-    libXau
-    libXaw
-    libXdmcp
-    libXext
-    libXfixes
-    libXfont2
-    libXmu
-    libXpm
-    libXrender
-    libXres
-    libXt
-    libdrm
-    libtirpc
-    libxcb
-    libxkbfile
-    libxshmfence
-    libxcvt
-    mesa-gl-headers
-    openssl
-    pixman
-    systemd
-    wayland
-    wayland-protocols
-    xkbcomp
-    xorgproto
-    xtrans
-    zlib
-  ]
-  ++ lib.optionals withLibunwind [
-    libunwind
-  ];
-  mesonFlags = [
-    (lib.mesonBool "xcsecurity" true)
-    (lib.mesonOption "default_font_path" defaultFontPath)
-    (lib.mesonOption "xkb_bin_dir" "${xkbcomp}/bin")
-    (lib.mesonOption "xkb_dir" "${xkeyboard_config}/etc/X11/xkb")
-    (lib.mesonOption "xkb_output_dir" "${placeholder "out"}/share/X11/xkb/compiled")
-    (lib.mesonBool "libunwind" withLibunwind)
-  ];
-
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "https://gitlab.freedesktop.org/xorg/xserver.git";
-    rev-prefix = "xwayland-";
-  };
-
-  meta = {
-    description = "X server for interfacing X11 apps with the Wayland protocol";
-    homepage = "https://wayland.freedesktop.org/xserver.html";
-    license = lib.licenses.mit;
-    mainProgram = "Xwayland";
-    maintainers = with lib.maintainers; [
-      emantor
-      k900
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d24e7993433..1e05f2605efd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9537,8 +9537,6 @@ with pkgs;
     in
     recurseIntoAttrs xorgPackages;
 
-  xwayland = callPackage ../servers/x11/xorg/xwayland.nix { };
-
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
     proxy-mysql =
