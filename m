From: "harold" <newworldba@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voiceio: init at 1.17.2
Date: Sun, 08 Nov 2026 17:46:00 +0000
Message-ID: <585022.patch.a0346f9c3681@nixpkgs.nixlore.dev>
In-Reply-To: <585022@nixpkgs.nixlore.dev>
References: <585022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585022/commits/a0346f9c36812a4cf012a85809440e00d06b3d9f
X-GitHub-Login: newworldba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 128 ++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..9ed9bbde5ac1
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  python3,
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
+
+let
+  py = python3.pkgs;
+
+  runtimeDeps = with py; [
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
+  systemPython = python3.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
+in
+py.buildPythonApplication rec {
+  pname = "voiceio";
+  version = "1.17.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Hugo0";
+    repo = "voiceio";
+    tag = "v${version}";
+    hash = "sha256-JaxgES628uAggK3/LQ10R479bgYOkoby7oMCfqTsYhQ=";
+  };
+
+  build-system = with py; [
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
+  dontWrapGApps = true;
+
+  pythonImportsCheck = [
+    "voiceio"
+    "voiceio.core.engine"
+  ];
+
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
+  passthru = {
+    inherit systemPython;
+  };
+
+  meta = {
+    description = "Offline voice dictation for Linux using faster-whisper";
+    homepage = "https://github.com/Hugo0/voiceio";
+    changelog = "https://github.com/Hugo0/voiceio/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
