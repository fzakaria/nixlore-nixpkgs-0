From: "Thieu Phu" <cps@Phus-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] voiceio: init at 1.18.3
Date: Fri, 13 Nov 2026 04:02:23 +0000
Message-ID: <587500.patch.b797a4e6639c@nixpkgs.nixlore.dev>
In-Reply-To: <587500@nixpkgs.nixlore.dev>
References: <587500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587500/commits/b797a4e6639ce8ae3be11223a6111ffe62d70b50
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offline voice dictation for Linux using faster-whisper.

Bump from 1.18.2 to 1.18.3 (current upstream release) and update the
source hash accordingly:

  nix-prefetch-url --unpack https://github.com/Hugo0/voiceio/archive/refs/tags/v1.18.3.tar.gz
  -> 1fnkidfbw5gmg79vgn0pscsm0dcvgj5ymrwqlrvxplr7vssk3pqq
  nix hash convert --hash-algo sha256 --to sri 1fnkidfbw5gmg79vgn0pscsm0dcvgj5ymrwqlrvxplr7vssk3pqq
  -> sha256-GN8xtd4n09t3ppjn6ot8mzVQNdMX2LfTefUVvlyL07o=

Assisted-by: Hermes Agent (minimax-m3.1-flash)
---
 pkgs/by-name/vo/voiceio/package.nix | 126 ++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/vo/voiceio/package.nix

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
new file mode 100644
index 000000000000..1af9eeba2cae
--- /dev/null
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -0,0 +1,126 @@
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
+  runtimeDeps = with python3.pkgs; [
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
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "voiceio";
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
+    (lib.getExe systemPython)
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Offline voice dictation for Linux using faster-whisper";
+    homepage = "https://github.com/Hugo0/voiceio";
+    changelog = "https://github.com/Hugo0/voiceio/releases/tag/v${finalAttrs.version}";
+    # Bundles the Silero VAD model (voiceio/models/silero_vad.onnx), which is
+    # MIT licensed like the code. Whisper/Parakeet weights are not shipped;
+    # they are downloaded at runtime under their own licenses (MIT /
+    # CC-BY-4.0), see upstream docs/models.md.
+    license = lib.licenses.mit;
+    mainProgram = "voiceio";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.trvorth ];
+  };
+})
