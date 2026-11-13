From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omacut: init at 0.8.4
Date: Fri, 13 Nov 2026 11:40:47 +0000
Message-ID: <587625.patch.a70592691588@nixpkgs.nixlore.dev>
In-Reply-To: <587625@nixpkgs.nixlore.dev>
References: <587625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587625/commits/a705926915887b5e098b8d4aa8cc5d0d8f720910
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Antigravity (Gemini 4 Carbon)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/om/omacut/package.nix | 81 ++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/om/omacut/package.nix

diff --git a/pkgs/by-name/om/omacut/package.nix b/pkgs/by-name/om/omacut/package.nix
new file mode 100644
index 000000000000..e21fe402acea
--- /dev/null
+++ b/pkgs/by-name/om/omacut/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  dbus,
+  qt6,
+  ffmpeg,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omacut";
+  version = "0.8.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "omacut";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A85pIRlt4lE1sE3d8FNi9CPTmhu0cQf8Gdci1qHx0t8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    qt6.qtwayland
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    dbus
+    ffmpeg
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtmultimedia}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtdeclarative}/${qt6.qtbase.qtPluginPrefix}"
+    export QML2_IMPORT_PATH="${qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}:${qt6.qtmultimedia}/${qt6.qtbase.qtQmlPrefix}"
+    DBUS_SESSION_BUS_ADDRESS="$(dbus-daemon --config-file=${dbus}/share/dbus-1/session.conf --fork --print-address)"
+    export DBUS_SESSION_BUS_ADDRESS
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 omacut "$out/bin/omacut"
+    install -Dm644 ../pkgbuild/omacut.svg "$out/share/icons/hicolor/scalable/apps/omacut.svg"
+    install -Dm644 ../pkgbuild/omacut.desktop "$out/share/applications/omacut.desktop"
+    runHook postInstall
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple video length trimmer written in Qt Quick";
+    homepage = "https://github.com/omacom/omacut";
+    changelog = "https://github.com/omacom/omacut/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+    mainProgram = "omacut";
+  };
+})
