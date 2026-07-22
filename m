From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scroll: init at 1.12.21
Date: Wed, 22 Jul 2026 19:27:50 +0000
Message-ID: <544657.patch.9479aec67cd6@nixpkgs.nixlore.dev>
In-Reply-To: <544657@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657/commits/9479aec67cd67ff02796f99b72a38c5de87ac503
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-unwrapped/package.nix | 160 +++++++++++++++++++
 pkgs/by-name/sc/scroll/package.nix           |  89 +++++++++++
 2 files changed, 249 insertions(+)
 create mode 100644 pkgs/by-name/sc/scroll-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sc/scroll/package.nix

diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
new file mode 100644
index 000000000000..aa96fe6b0488
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-unwrapped/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  scdoc,
+  libGL,
+  wayland,
+  libxkbcommon,
+  pcre2,
+  json_c,
+  libevdev,
+  pango,
+  cairo,
+  libinput,
+  gdk-pixbuf,
+  librsvg,
+  wayland-protocols,
+  libdrm,
+  evdev-proto,
+  # Scroll-specific:
+  glslang,
+  hwdata,
+  lua54Packages,
+  vulkan-loader,
+  xwayland,
+  seatd,
+  lcms,
+  libdisplay-info,
+  libxcb-render-util,
+  libxcb-errors,
+  libliftoff,
+  libgbm,
+  readline,
+  # Used by the NixOS module:
+  isNixOS ? false,
+  enableXWayland ? true,
+  libxcb-wm,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  trayEnabled ? systemdSupport,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scroll-unwrapped";
+  version = "1.12.21";
+
+  inherit
+    enableXWayland
+    isNixOS
+    systemdSupport
+    trayEnabled
+    ;
+  src = fetchFromGitHub {
+    owner = "dawsers";
+    repo = "scroll";
+    rev = finalAttrs.version;
+    hash = "sha256-WlCM+g2fY3Kr5B5zf+TVpPHCJpflO/fmAKz9yuoCAsI=";
+  };
+
+  patches = [ ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    scdoc
+
+    # Scroll-specific
+    glslang
+    lcms
+    hwdata
+    libliftoff
+  ];
+
+  buildInputs = [
+    libGL
+    wayland
+    libxkbcommon
+    pcre2
+    json_c
+    libevdev
+    pango
+    cairo
+    libinput
+    gdk-pixbuf
+    librsvg
+    wayland-protocols
+    libdrm
+    # Scroll uses its own version of wlroots
+
+    # Scroll-specific
+    lua54Packages.lua
+    vulkan-loader
+    seatd
+    lcms
+    libdisplay-info
+    libliftoff
+    libgbm
+    readline
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    evdev-proto
+  ]
+  ++ lib.optionals finalAttrs.enableXWayland [
+    libxcb-wm
+    # Scroll-specific
+    xwayland
+    libxcb-render-util
+    libxcb-errors
+  ];
+
+  mesonFlags =
+    let
+      inherit (lib.strings) mesonEnable mesonOption;
+
+      # The "sd-bus-provider" meson option does not include a "none" option,
+      # but it is silently ignored iff "-Dtray=disabled".  We use "basu"
+      # (which is not in nixpkgs) instead of "none" to alert us if this
+      # changes: https://github.com/swaywm/sway/issues/6843#issuecomment-1047288761
+      # assert trayEnabled -> systemdSupport && dbusSupport;
+
+      sd-bus-provider = if systemdSupport then "libsystemd" else "basu";
+    in
+    [
+      (mesonOption "sd-bus-provider" sd-bus-provider)
+      (mesonEnable "tray" finalAttrs.trayEnabled)
+      # Scroll-specific
+      (lib.strings.mesonOption "c_args" "-Wno-error=maybe-uninitialized")
+    ];
+
+  meta = {
+    description = "Sway fork with a scrolling tiling layout";
+    longDescription = ''
+      Scroll is a Wayland compositor forked from Sway. The main difference is
+      scroll only supports a scrolling layout similar to PaperWM.
+      scroll works very similarly to hyprscroller and is mostly compatible with
+      Sway configurations aside from the window layout. It adds some features
+      such as animations, overview and jump modes, Lua scripting, trails and
+      trailmarks or pinning windows.
+    '';
+    homepage = "https://github.com/dawsers/scroll";
+    changelog = "https://github.com/dawsers/scroll/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    maintainers = with lib.maintainers; [ olimoli ];
+    mainProgram = "scroll";
+  };
+})
diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
new file mode 100644
index 000000000000..43a4c93bbb8d
--- /dev/null
+++ b/pkgs/by-name/sc/scroll/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  scroll-unwrapped,
+  makeWrapper,
+  symlinkJoin,
+  writeShellScriptBin,
+  withBaseWrapper ? true,
+  extraSessionCommands ? "",
+  dbus,
+  withGtkWrapper ? false,
+  wrapGAppsHook3,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  extraOptions ? [ ], # E.g.: [ "--verbose" ]
+  # Used by the NixOS module:
+  isNixOS ? false,
+
+  enableXWayland ? true,
+  dbusSupport ? true,
+}:
+
+assert extraSessionCommands != "" -> withBaseWrapper;
+
+let
+  inherit (builtins) replaceStrings;
+  inherit (lib.lists) optional optionals;
+  inherit (lib.meta) getExe;
+  inherit (lib.strings) concatMapStrings optionalString;
+
+  scroll = scroll-unwrapped.overrideAttrs (old: {
+    inherit isNixOS enableXWayland;
+  });
+  baseWrapper = writeShellScriptBin scroll.meta.mainProgram ''
+    set -o errexit
+    if [ ! "$_SWAY_WRAPPER_ALREADY_EXECUTED" ]; then
+      export XDG_CURRENT_DESKTOP=${scroll.meta.mainProgram}
+      ${extraSessionCommands}
+      export _SWAY_WRAPPER_ALREADY_EXECUTED=1
+    fi
+    if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
+      export DBUS_SESSION_BUS_ADDRESS
+      exec ${getExe scroll} "$@"
+    elif [ -n "$XDG_RUNTIME_DIR" ] && [ -S "$XDG_RUNTIME_DIR/bus" ]; then
+      # Prefer the systemd --user bus (dbus-daemon or dbus-broker) over
+      # spawning a redundant session bus via dbus-run-session.
+      export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
+      exec ${getExe scroll} "$@"
+    else
+      exec ${optionalString dbusSupport "${dbus}/bin/dbus-run-session"} ${getExe scroll} "$@"
+    fi
+  '';
+in
+symlinkJoin {
+  pname = replaceStrings [ "-unwrapped" ] [ "" ] scroll.pname;
+  inherit (scroll) version;
+
+  paths = (optional withBaseWrapper baseWrapper) ++ [ scroll ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [ makeWrapper ] ++ (optional withGtkWrapper wrapGAppsHook3);
+
+  buildInputs = optionals withGtkWrapper [
+    gdk-pixbuf
+    glib
+    gtk3
+  ];
+
+  # We want to run wrapProgram manually
+  dontWrapGApps = true;
+
+  postBuild = ''
+    ${optionalString withGtkWrapper "gappsWrapperArgsHook"}
+
+    wrapProgram $out/bin/${scroll.meta.mainProgram} \
+      ${optionalString withGtkWrapper ''"''${gappsWrapperArgs[@]}"''} \
+      ${optionalString (extraOptions != [ ])
+        "${concatMapStrings (x: " --add-flags " + x) extraOptions}"
+      }
+  '';
+
+  passthru = {
+    inherit (scroll.passthru) tests;
+    providedSessions = [ scroll.meta.mainProgram ];
+  };
+
+  inherit (scroll) meta;
+}
