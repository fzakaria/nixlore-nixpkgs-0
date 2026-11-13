From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omawrite: init at 0.7.8
Date: Fri, 13 Nov 2026 11:38:07 +0000
Message-ID: <587624.patch.bc18d8554971@nixpkgs.nixlore.dev>
In-Reply-To: <587624@nixpkgs.nixlore.dev>
References: <587624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587624/commits/bc18d8554971982657d064d70539aa2278b6bdbc
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Antigravity (Gemini 4 Carbon)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/om/omawrite/package.nix | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/om/omawrite/package.nix

diff --git a/pkgs/by-name/om/omawrite/package.nix b/pkgs/by-name/om/omawrite/package.nix
new file mode 100644
index 000000000000..17eacba2b5a8
--- /dev/null
+++ b/pkgs/by-name/om/omawrite/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  dbus,
+  fontconfig,
+  makeFontsConf,
+  noto-fonts,
+  noto-fonts-cjk-sans,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omawrite";
+  version = "0.7.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "omawrite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wsNNpCPneuAdu9rvxvM0PYnSBZGA3rMLjehbXarXBSs=";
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
+  # dbus-daemon --session looks for /etc/dbus-1/session.conf, which does not exist in the Nix sandbox.
+  postPatch = ''
+    substituteInPlace tests/omawrite_tests.cpp \
+      --replace-fail 'QStringLiteral("--session")' 'QStringLiteral("--config-file=${dbus}/share/dbus-1/session.conf")'
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtdeclarative}/${qt6.qtbase.qtPluginPrefix}"
+    export QML2_IMPORT_PATH="${qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}"
+    export FONTCONFIG_FILE=${
+      makeFontsConf {
+        fontDirectories = [
+          noto-fonts
+          noto-fonts-cjk-sans
+        ];
+        includes = [ "${fontconfig.out}/etc/fonts/conf.d" ];
+      }
+    }
+    DBUS_SESSION_BUS_ADDRESS="$(dbus-daemon --config-file=${dbus}/share/dbus-1/session.conf --fork --print-address)"
+    export DBUS_SESSION_BUS_ADDRESS
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 omawrite "$out/bin/omawrite"
+    install -Dm644 ../pkgbuild/omawrite.svg "$out/share/icons/hicolor/scalable/apps/omawrite.svg"
+    install -Dm644 ../pkgbuild/omawrite.desktop "$out/share/applications/omawrite.desktop"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Distraction-free Markdown writing app built with Qt Quick";
+    homepage = "https://github.com/omacom/omawrite";
+    changelog = "https://github.com/omacom/omawrite/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+    mainProgram = "omawrite";
+  };
+})
