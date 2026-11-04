From: "Klowor2002" <135184885+Klowor2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] voiceio: init at 1.15.2
Date: Wed, 04 Nov 2026 11:32:16 +0000
Message-ID: <583154.patch.8818b8ff8008@nixpkgs.nixlore.dev>
In-Reply-To: <583154@nixpkgs.nixlore.dev>
References: <583154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583154/commits/8818b8ff800863863a34430d468c31b165a3c919
X-GitHub-Login: Klowor2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 133 ++++++++++++++++++++++++++++
 1 file changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..9816a02e0dfa
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,133 @@
+# voiceio for nixpkgs — adapted from upstream's nix/package.nix (which follows
+# NostraDavid's nixcfg derivation), converted to a fetchPypi by-name package.
+# NOTE: not yet test-built (no Nix toolchain on the prep machine); CI (ofborg)
+# will build it on the PR.
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  wrapGAppsHook3,
+  gobject-introspection,
+  at-spi2-core,
+  gdk-pixbuf,
+  gtk3,
+  harfbuzz,
+  pango,
+  ibus,
+  libayatana-appindicator,
+  libnotify,
+  procps,
+  wl-clipboard,
+  wtype,
+  xclip,
+  xdotool,
+  ydotool,
+}:
+
+let
+  # Base + `desktop` extra. `server`/`tts`/`train`/`sherpa` stay opt-in.
+  runtimeDeps = with python3Packages; [
+    faster-whisper
+    numpy
+    onnxruntime
+    wordfreq
+    sounddevice
+    evdev
+    pynput
+    pystray
+    pillow
+  ];
+
+  # The IBus engine and the AppIndicator tray run under an interpreter that
+  # has PyGObject; voiceio finds it through VOICEIO_SYSTEM_PYTHON.
+  systemPython = python3Packages.python.withPackages (
+    ps: runtimeDeps ++ [ ps.pygobject3 ]
+  );
+in
+python3Packages.buildPythonApplication rec {
+  pname = "python-voiceio";
+  version = "1.15.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-H+C/01/BNYqtbosTMr5v8cuJe8h7XT+BFbzLJpaRaRw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = runtimeDeps;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    ibus
+    libayatana-appindicator
+  ];
+
+  # Fold the GApps environment into the Python wrapper (see preFixup)
+  # instead of wrapping every program twice.
+  dontWrapGApps = true;
+
+  pythonImportsCheck = [
+    "voiceio"
+    "voiceio.core.engine"
+  ];
+
+  # Upstream runs its test suite in its flake checks, not on every build.
+  doCheck = false;
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ibus
+      libnotify
+      procps
+      wl-clipboard
+      wtype
+      xclip
+      xdotool
+      ydotool
+    ])
+    "--prefix"
+    "GI_TYPELIB_PATH"
+    ":"
+    (lib.makeSearchPath "lib/girepository-1.0" [
+      at-spi2-core
+      gdk-pixbuf
+      gobject-introspection
+      gtk3
+      harfbuzz
+      ibus
+      libayatana-appindicator
+      pango.out
+    ])
+    "--set"
+    "VOICEIO_SYSTEM_PYTHON"
+    "${systemPython}/bin/python3"
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru = { inherit systemPython; };
+
+  meta = {
+    description = "Offline voice dictation for Linux";
+    homepage = "https://github.com/Hugo0/voiceio";
+    changelog = "https://github.com/Hugo0/voiceio/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+  };
+}
