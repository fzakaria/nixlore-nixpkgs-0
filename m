From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipewire-control-center: init at 0.5.0
Date: Wed, 12 Aug 2026 18:44:06 +0000
Message-ID: <552010.patch.1c2231783114@nixpkgs.nixlore.dev>
In-Reply-To: <552010@nixpkgs.nixlore.dev>
References: <552010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552010/commits/1c22317831143e33864cb30d789b27a13f5503c6
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pipewire-control-center/package.nix    | 94 +++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipewire-control-center/package.nix

diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
new file mode 100644
index 000000000000..cc1ba1fe91ce
--- /dev/null
+++ b/pkgs/by-name/pi/pipewire-control-center/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pipewire-control-center";
+  version = "0.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "knightinfected";
+    repo = "PipeWireController";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-18Tbwv4uv75U+l7TQY+6spppB5OkSfHmDn2pSy5EUGM=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+    pycairo
+    pygobject3
+    soundfile
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "io.github.knightinfected.PipeWireControlCenter";
+      desktopName = "PipeWire Controller";
+      comment = "Configure PipeWire, filter chains and HRIR virtual surround without editing files";
+      exec = "pipewire-control-center";
+      icon = "audio-card";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Settings"
+      ];
+      keywords = [
+        "pipewire"
+        "audio"
+        "surround"
+        "hrir"
+        "equalizer"
+        "filter"
+        "pwcc"
+      ];
+      startupWMClass = "io.github.knightinfected.PipeWireControlCenter";
+    })
+  ];
+
+  pythonImportsCheck = [
+    "pwctl"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GTK4/libadwaita audio control center for PipeWire";
+    longDescription = ''
+      A GUI control center for PipeWire providing audio management, signal paths,
+      virtual devices, a live patchbay, parametric equalizer, performance monitoring,
+      filter chains, microphone cleanup (echo/noise reduction), HRIR virtual surround,
+      routing snapshots, per-app policies, and LADSPA/LV2 effect inserts.
+    '';
+    homepage = "https://github.com/knightinfected/PipeWireController";
+    changelog = "https://github.com/knightinfected/PipeWireController/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arison ];
+    mainProgram = "pipewire-control-center";
+  };
+})
