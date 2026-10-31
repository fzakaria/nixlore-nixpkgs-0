From: "kosoyyagent" <kosoyy99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] voiceio: init at 1.15.1
Date: Sat, 31 Oct 2026 00:32:21 +0000
Message-ID: <581201.patch.d5ae9b9b744d@nixpkgs.nixlore.dev>
In-Reply-To: <581201@nixpkgs.nixlore.dev>
References: <581201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581201/commits/d5ae9b9b744de012eb557790f7b9dff000dec7ff
X-GitHub-Login: kosoyyagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 139 ++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..ac963ec1c33b
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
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
+let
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
+  pname = "voiceio";
+  version = "1.15.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Hugo0";
+    repo = "voiceio";
+    tag = "v${version}";
+    hash = "sha256-Bh5YMT9ZHRRMJZX2i+altxj20ETUZH/aILw67s/urY8=";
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
+  doCheck = false;
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+    aiohttp
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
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
+    description = "Voice dictation for Linux. Speak -> text, locally, instantly";
+    homepage = "https://github.com/Hugo0/voiceio";
+    changelog = "https://github.com/Hugo0/voiceio/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kosoyyagent ];
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+  };
+}
