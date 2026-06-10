From: "DmitriySafiullin" <dmisaf@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] init: cable at 0.10.9
Date: Wed, 10 Jun 2026 13:17:29 +0000
Message-ID: <530353.patch.f721f1200e9e@nixpkgs.nixlore.dev>
In-Reply-To: <530353@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353/commits/f721f1200e9e3a0ea73a60146efe3c798bd45f36
X-GitHub-Login: DimseBoms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cable/package.nix | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ca/cable/package.nix

diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
new file mode 100644
index 000000000000..532a303845ed
--- /dev/null
+++ b/pkgs/by-name/ca/cable/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  qt6,
+  hicolor-icon-theme,
+  pipewire,
+  wireplumber,
+  pulseaudio,
+  aj-snapshot,
+  jack-example-tools,
+  graphviz,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "cable";
+  version = "0.10.9";
+
+  src = fetchFromGitHub {
+    owner = "magillos";
+    repo = "Cable";
+    rev = finalAttrs.version;
+    hash = "sha256-o5OsJ2mOUr+51C0oB3owKXDr9qvG+D7L07j6cGhrS1o=";
+  };
+
+  pyproject = true;
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtsvg
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.dbus-python
+    python3.pkgs.pyqt6
+    python3.pkgs.requests
+    python3.pkgs.packaging
+    python3.pkgs.pyalsaaudio
+    python3.pkgs.graphviz
+    python3.pkgs.jack-client
+  ];
+
+  dontWrapQtApps = true;
+
+  # Full transitive closure is required: the child process launched via
+  # QProcess(sys.executable, …) inherits PYTHONPATH but not the wrapper's
+  # site.addsitedir() calls, so transitive deps must be explicit.
+  postFixup =
+    let
+      inherit (python3) sitePackages;
+      allPythonDeps = python3.pkgs.requiredPythonModules finalAttrs.propagatedBuildInputs;
+      pythonpath = lib.concatMapStringsSep ":" (pkg: "${pkg}/${sitePackages}") allPythonDeps;
+      runtimePath = lib.makeBinPath [
+        pipewire
+        wireplumber
+        pulseaudio
+        aj-snapshot
+        jack-example-tools
+        graphviz
+      ];
+    in
+    ''
+      wrapQtApp "$out/bin/cable" \
+        --prefix PATH : "${runtimePath}" \
+        --set PYTHONPATH "$out/${sitePackages}:${pythonpath}"
+    '';
+
+  postInstall = ''
+    # process.py spawns connection-manager.py via QProcess(sys.executable, …),
+    # bypassing the Nix wrapper. Place it in site-packages so the relative
+    # path lookup in process.py resolves correctly at runtime.
+    cp $src/connection-manager.py \
+       $out/${python3.sitePackages}/connection-manager.py
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp $src/*.svg $out/share/icons/hicolor/scalable/apps
+    # index.theme is required for Qt to recognise this as a valid icon search path.
+    cp ${hicolor-icon-theme}/share/icons/hicolor/index.theme \
+       $out/share/icons/hicolor/index.theme
+
+    install -Dm644 $src/com.github.magillos.cable.desktop \
+      $out/share/applications/com.github.magillos.cable.desktop
+  '';
+
+  meta = {
+    description = "GUI to dynamically modify PipeWire and WirePlumber settings at runtime";
+    homepage = "https://github.com/magillos/Cable";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "cable";
+    platforms = lib.platforms.linux;
+  };
+})
