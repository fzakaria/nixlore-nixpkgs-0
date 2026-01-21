From: "Jalil Arfaoui" <jalil@arfaoui.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deemix: init at 0.4.3
Date: Wed, 21 Jan 2026 23:33:27 +0000
Message-ID: <482474.patch.79ad1908c441@nixpkgs.nixlore.dev>
In-Reply-To: <482474@nixpkgs.nixlore.dev>
References: <482474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482474/commits/79ad1908c4416e6e71ece54d6ec92ce46673a53d
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   1 +
 nixos/tests/deemix.nix             |  33 +++++
 pkgs/by-name/de/deemix/package.nix | 216 +++++++++++++++++++++++++++++
 3 files changed, 250 insertions(+)
 create mode 100644 nixos/tests/deemix.nix
 create mode 100644 pkgs/by-name/de/deemix/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6cd4ac9a4ecb..9c0e74b4b817 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -452,6 +452,7 @@ in
   dconf = runTest ./dconf.nix;
   ddns-updater = runTest ./ddns-updater.nix;
   deconz = runTest ./deconz.nix;
+  deemix = runTest ./deemix.nix;
   deluge = runTest ./deluge.nix;
   dendrite = runTest ./matrix/dendrite.nix;
   dep-scan = runTest ./dep-scan.nix;
diff --git a/nixos/tests/deemix.nix b/nixos/tests/deemix.nix
new file mode 100644
index 000000000000..b340a23c9f73
--- /dev/null
+++ b/nixos/tests/deemix.nix
@@ -0,0 +1,33 @@
+{ pkgs, ... }:
+{
+  name = "deemix";
+  meta.maintainers = with pkgs.lib.maintainers; [ JalilArfaoui ];
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+      test-support.displayManager.auto.user = "alice";
+      environment.systemPackages = [ pkgs.deemix ];
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    start_all()
+    machine.wait_for_x()
+
+    # Start deemix
+    machine.execute("su - alice -c deemix >&2 &")
+
+    # Wait for the Deemix window to appear
+    # The app shows "deemix" in the title bar
+    machine.wait_for_text("deemix")
+    machine.screenshot("deemix")
+  '';
+}
diff --git a/pkgs/by-name/de/deemix/package.nix b/pkgs/by-name/de/deemix/package.nix
new file mode 100644
index 000000000000..ad8d4f44c3aa
--- /dev/null
+++ b/pkgs/by-name/de/deemix/package.nix
@@ -0,0 +1,216 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zstd,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+  nixosTests,
+  # Audio
+  alsa-lib,
+  libpulseaudio,
+  pipewire,
+  # GTK/GUI toolkit
+  atk,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  pango,
+  # Graphics/rendering (Electron/Chromium)
+  libdrm,
+  libgbm,
+  libglvnd,
+  # X11
+  libX11,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXScrnSaver,
+  libXtst,
+  libxcb,
+  libxshmfence,
+  # Wayland
+  wayland,
+  # System libraries
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  libnotify,
+  libuuid,
+  systemdLibs,
+  # Chromium security (NSS/NSPR)
+  nspr,
+  nss,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deemix";
+  version = "0.4.3";
+
+  src = fetchurl {
+    url = "https://github.com/bambanah/deemix/releases/download/deemix-gui%40${finalAttrs.version}/deemix_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-rc/ZHbtRY4ceQsb1hvEVnQulvcjKIMLxPpRxlqujNXY=";
+  };
+
+  nativeBuildInputs = [
+    zstd # Decompress data.tar.zst
+    autoPatchelfHook # Automatically patch ELF binaries
+    makeWrapper # Create wrapper scripts
+    wrapGAppsHook3 # GTK3 application wrapper
+  ];
+
+  # Libraries needed at build time for autoPatchelfHook to resolve
+  buildInputs = [
+    alsa-lib
+    cups
+    libdrm
+    libgbm
+    libuuid
+    libX11
+    libXdamage
+    libXScrnSaver
+    libXtst
+    libxcb
+    libxshmfence
+    nspr
+    nss
+  ];
+
+  dontWrapGApps = true;
+
+  # Libraries needed at runtime via LD_LIBRARY_PATH
+  # Electron apps dynamically load many libraries not detected by autoPatchelfHook
+  libPath = lib.makeLibraryPath [
+    # Audio backends
+    alsa-lib # ALSA sound
+    libpulseaudio # PulseAudio
+    pipewire # Modern audio server
+
+    # GTK3 stack for UI rendering
+    atk # Accessibility toolkit
+    at-spi2-atk # Accessibility bridge
+    at-spi2-core # Accessibility core
+    cairo # 2D graphics
+    gdk-pixbuf # Image loading
+    glib # GLib utilities
+    gtk3 # GTK3 widgets
+    pango # Text rendering
+
+    # Graphics and GPU acceleration
+    libdrm # Direct Rendering Manager
+    libgbm # Generic Buffer Management
+    libglvnd # OpenGL vendor dispatch
+
+    # X11 display server
+    libX11 # Core X11
+    libXcomposite # Compositing
+    libXcursor # Cursor rendering
+    libXdamage # Damage tracking
+    libXext # X extensions
+    libXfixes # X fixes
+    libXi # X input
+    libXrandr # Resolution/rotation
+    libXrender # Render extension
+    libXScrnSaver # Screen saver
+    libXtst # Testing extension
+    libxcb # X protocol C binding
+    libxshmfence # Shared memory fences
+
+    # Wayland display server
+    wayland
+
+    # System services
+    cups # Printing support
+    dbus # Inter-process communication
+    expat # XML parsing
+    fontconfig # Font configuration
+    freetype # Font rendering
+    libnotify # Desktop notifications
+    libuuid # UUID generation
+    systemdLibs # systemd integration
+
+    # Chromium security stack
+    nspr # Netscape Portable Runtime
+    nss # Network Security Services
+
+    # C++ standard library
+    stdenv.cc.cc
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    # Extract .deb manually to avoid SUID permission errors on chrome-sandbox
+    # Uses user namespaces for sandboxing instead of SUID binary
+    ar x $src
+    tar --no-same-permissions -xf data.tar.*
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt/deemix,share/pixmaps,share/icons/hicolor/256x256/apps}
+    mv usr/lib/deemix/* $out/opt/deemix/
+
+    chmod +x $out/opt/deemix/deemix-gui
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+        $out/opt/deemix/deemix-gui
+
+    wrapProgramShell $out/opt/deemix/deemix-gui \
+        "''${gappsWrapperArgs[@]}" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+        --prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/opt/deemix
+
+    ln -s $out/opt/deemix/deemix-gui $out/bin/deemix
+
+    mv usr/share/pixmaps/deemix.png $out/share/pixmaps/
+    ln -s $out/share/pixmaps/deemix.png $out/share/icons/hicolor/256x256/apps/
+
+    ln -s "$desktopItem/share/applications" $out/share/
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "deemix";
+    exec = "deemix %U";
+    icon = "deemix";
+    desktopName = "Deemix";
+    genericName = "Music Downloader";
+    comment = finalAttrs.meta.description;
+    categories = [
+      "Audio"
+      "AudioVideo"
+    ];
+    startupWMClass = "deemix";
+  };
+
+  passthru.tests = {
+    deemix = nixosTests.deemix;
+  };
+
+  meta = {
+    description = "Deezer downloader built from the ashes of Deezloader Remix";
+    homepage = "https://github.com/bambanah/deemix";
+    downloadPage = "https://github.com/bambanah/deemix/releases";
+    changelog = "https://github.com/bambanah/deemix/releases/tag/deemix-gui%40${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ JalilArfaoui ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "deemix";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
