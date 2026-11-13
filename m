From: "Freezex121" <57021374+Freezex121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voiceio: init at 1.18.3
Date: Fri, 13 Nov 2026 13:41:20 +0000
Message-ID: <587684.patch.2eaf4cf6036d@nixpkgs.nixlore.dev>
In-Reply-To: <587684@nixpkgs.nixlore.dev>
References: <587684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587684/commits/2eaf4cf6036d6dea8a6936273b5cdeeb8a1a4292
X-GitHub-Login: Freezex121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 133 ++++++++++++++++++++++++++++
 1 file changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..a8add7f805c3
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  at-spi2-core,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  gobject-introspection,
+  gtk3,
+  harfbuzz,
+  ibus,
+  libayatana-appindicator,
+  libnotify,
+  pango,
+  procps,
+  python3,
+  wl-clipboard,
+  wrapGAppsHook3,
+  wtype,
+  xclip,
+  xdotool,
+  ydotool,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "python-voiceio";
+  version = "1.18.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Hugo0";
+    repo = "voiceio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GN8xtd4n09t3ppjn6ot8mzVQNdMX2LfTefUVvlyL07o=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    evdev
+    faster-whisper
+    numpy
+    onnxruntime
+    pillow
+    pynput
+    pystray
+    sounddevice
+    wordfreq
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    ibus
+    libayatana-appindicator
+  ];
+
+  # The GApps environment is folded into the single Python wrapper in preFixup.
+  dontWrapGApps = true;
+
+  # The test suite needs model downloads; the flake runs it separately.
+  doCheck = false;
+
+  pythonImportsCheck = [ "voiceio" ];
+
+  makeWrapperArgs =
+    let
+      # IBus engine and AppIndicator tray run under an interpreter that has
+      # PyGObject; voiceio looks it up through VOICEIO_SYSTEM_PYTHON.
+      systemPython = python3.withPackages (
+        ps: with ps; [
+          evdev
+          faster-whisper
+          numpy
+          onnxruntime
+          pillow
+          pynput
+          pystray
+          pygobject3
+          sounddevice
+          wordfreq
+        ]
+      );
+    in
+    [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [
+        ibus
+        libnotify
+        procps
+        wl-clipboard
+        wtype
+        xclip
+        xdotool
+        ydotool
+      ])
+      "--prefix"
+      "GI_TYPELIB_PATH"
+      ":"
+      (lib.makeSearchPath "lib/girepository-1.0" [
+        at-spi2-core
+        gdk-pixbuf
+        gobject-introspection
+        gtk3
+        harfbuzz
+        ibus
+        libayatana-appindicator
+        pango.out
+      ])
+      "--set"
+      "VOICEIO_SYSTEM_PYTHON"
+      "${systemPython}/bin/python3"
+    ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Local voice dictation for Linux: speak, and the text appears at your cursor";
+    homepage = "https://voiceio.dev/";
+    license = lib.licenses.mit;
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+  };
+})
