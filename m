From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omacalc: init at 0.4.2
Date: Fri, 13 Nov 2026 11:34:30 +0000
Message-ID: <587623.patch.7be90789db86@nixpkgs.nixlore.dev>
In-Reply-To: <587623@nixpkgs.nixlore.dev>
References: <587623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587623/commits/7be90789db86f31233b558516c606a5105a9eac6
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Antigravity (Gemini 4 Carbon)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/om/omacalc/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/om/omacalc/package.nix

diff --git a/pkgs/by-name/om/omacalc/package.nix b/pkgs/by-name/om/omacalc/package.nix
new file mode 100644
index 000000000000..5dad478bd123
--- /dev/null
+++ b/pkgs/by-name/om/omacalc/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  dbus,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omacalc";
+  version = "0.4.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "omacalc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7VnysQdDX9I/a1hQZjcZlvLy9ioxeC4UDls/FSYIQtw=";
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
+    qt6.qtwayland
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    dbus
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtdeclarative}/${qt6.qtbase.qtPluginPrefix}"
+    export QML2_IMPORT_PATH="${qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}"
+    DBUS_SESSION_BUS_ADDRESS="$(dbus-daemon --config-file=${dbus}/share/dbus-1/session.conf --fork --print-address)"
+    export DBUS_SESSION_BUS_ADDRESS
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 omacalc "$out/bin/omacalc"
+    install -Dm644 ../pkgbuild/omacalc.svg "$out/share/icons/hicolor/scalable/apps/omacalc.svg"
+    install -Dm644 ../pkgbuild/omacalc.desktop "$out/share/applications/omacalc.desktop"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple calculator written in Qt Quick";
+    homepage = "https://github.com/omacom/omacalc";
+    changelog = "https://github.com/omacom/omacalc/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+    mainProgram = "omacalc";
+  };
+})
