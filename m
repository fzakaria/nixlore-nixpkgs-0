From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lambdock: init at 0.6.7
Date: Thu, 06 Aug 2026 14:15:38 +0000
Message-ID: <549891.patch.848512a845cc@nixpkgs.nixlore.dev>
In-Reply-To: <549891@nixpkgs.nixlore.dev>
References: <549891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549891/commits/848512a845ccd220b5acf52e07c714a76deb782a
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lambdock/package.nix | 91 ++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/la/lambdock/package.nix

diff --git a/pkgs/by-name/la/lambdock/package.nix b/pkgs/by-name/la/lambdock/package.nix
new file mode 100644
index 000000000000..4081dfd58f4a
--- /dev/null
+++ b/pkgs/by-name/la/lambdock/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  glib,
+  wrapGAppsHook4,
+  xvfb-run,
+  dbus,
+  fontconfig,
+  gtk4,
+  gtk4-layer-shell,
+  guile,
+  wayland,
+  wayland-protocols,
+  wlr-protocols,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lambdock";
+  version = "0.6.7";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "lambdock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0Ca2twkV6lKdqlw5jp8/bzE5lBoGhR8zaECRRg2wWrY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+    guile
+    wayland
+    wayland-protocols
+    wlr-protocols
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    xvfb-run
+    dbus
+    fontconfig
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    # GTK / X11 test environment configuration
+    export HOME=$TMPDIR
+    export XDG_RUNTIME_DIR=$TMPDIR
+    export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
+
+    # Disable accessibility bus queries and force GTK to use X11 under Xvfb
+    export GTK_A11Y=none
+    export GDK_BACKEND=x11
+
+    # Start DBus session bus
+    dbus-daemon --config-file=${dbus}/share/dbus-1/session.conf --fork --print-address 5 5>dbus_address
+    export DBUS_SESSION_BUS_ADDRESS=$(cat dbus_address)
+
+    # Run tests on virtual display
+    xvfb-run -s "-screen 0 1024x768x24" meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Wayland desktop dock customizable with GNU Guile Scheme";
+    homepage = "https://codeberg.org/jjba23/lambdock";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    mainProgram = "lambdock";
+  };
+})
