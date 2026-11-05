From: "alkeke45-cpu" <alkeke45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voiceio: init at 1.15.2
Date: Thu, 05 Nov 2026 07:21:46 +0000
Message-ID: <583494.patch.0ae2e9a19cb5@nixpkgs.nixlore.dev>
In-Reply-To: <583494@nixpkgs.nixlore.dev>
References: <583494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583494/commits/0ae2e9a19cb519281c8d1dc1e41f97bdd086fa16
X-GitHub-Login: alkeke45-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..670f5a40f488
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  gobject-introspection,
+  wrapGAppsHook3,
+  gtk3,
+  libayatana-appindicator,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "voiceio";
+  version = "1.15.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "python-voiceio";
+    inherit version;
+    hash = "sha256-H+C/01/BNYqtbosTMr5v8cuJe8h7XT+BFbzLJpaRaRw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libayatana-appindicator
+  ];
+
+  dependencies = with python3Packages; [
+    faster-whisper
+    numpy
+    onnxruntime
+    wordfreq
+    # `desktop` extra: microphone capture, global hotkeys, tray icon
+    sounddevice
+    evdev
+    pynput
+    pystray
+    pillow
+  ];
+
+  # Fold the GApps environment into the Python wrapper instead of
+  # wrapping every program twice.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # The upstream test suite needs a microphone and a display session;
+  # it is exercised by the project's own flake checks, not at build time.
+  doCheck = false;
+
+  pythonImportsCheck = [ "voiceio" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline voice dictation for Linux: speak and text streams into the focused app, decoded fully on-device";
+    homepage = "https://voiceio.dev";
+    license = lib.licenses.mit;
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+  };
+}
