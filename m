From: =?utf-8?q?Efe_K=C3=BC=C3=A7=C3=BCkvardar?= <proturkgamerefe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] the-island-of-linux: init at 1.1.2
Date: Thu, 10 Dec 2026 09:15:32 +0000
Message-ID: <600246.patch.9aa536668735@nixpkgs.nixlore.dev>
In-Reply-To: <600246@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246/commits/9aa5366687358f59eab39b4d0b7e7c482be748f0
X-GitHub-Login: Efon845939
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../th/the-island-of-linux/package.nix        | 123 ++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/th/the-island-of-linux/package.nix

diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
new file mode 100644
index 000000000000..0467bffa836f
--- /dev/null
+++ b/pkgs/by-name/th/the-island-of-linux/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  python3,
+  qt6,
+  kdePackages,
+  pipewire,
+  nix-update-script,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.psutil
+    ps.pyside6
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "the-island-of-linux";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Efon845939";
+    repo = "the-island-of-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-00gV1na2b1AXhhlhTQsNR6qgQt8RfptE7j2PZjQqpTw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    qt6.qtbase
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    kdePackages.kwindowsystem
+    kdePackages.libkscreen
+    kdePackages.kcmutils
+    pipewire
+    pythonEnv
+  ];
+
+  dontWrapQtApps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    NATIVE_DIR="com.arvin.dynamicisland/contents/ui/native"
+    MOC_BIN="$(command -v moc || true)"
+    for cand in \
+      "${lib.getDev qt6.qtbase}/libexec/moc" \
+      "${qt6.qtbase}/libexec/moc" \
+      "${lib.getLib qt6.qtbase}/libexec/moc"
+    do
+      if [ -z "$MOC_BIN" ] && [ -x "$cand" ]; then
+        MOC_BIN="$cand"
+      fi
+    done
+    if [ -z "$MOC_BIN" ]; then
+      echo "Could not locate Qt6 moc executable" >&2
+      exit 1
+    fi
+
+    QT_CFLAGS="$(pkg-config --cflags Qt6Core Qt6Gui Qt6Qml Qt6Network Qt6Widgets Qt6DBus)"
+    KF_CFLAGS="-I${lib.getDev kdePackages.kwindowsystem}/include/KF6/KWindowSystem -I${lib.getDev kdePackages.libkscreen}/include/KF6/KScreen"
+    INC_FLAGS="$QT_CFLAGS $KF_CFLAGS"
+    LIB_FLAGS="-lstdc++ $(pkg-config --libs Qt6Qml Qt6Gui Qt6Core Qt6DBus) -lKF6WindowSystem -lKF6ScreenDpms"
+
+    "$MOC_BIN" $INC_FLAGS "$NATIVE_DIR/plugin.cpp" -o "$NATIVE_DIR/plugin.moc"
+    for hdr in archive power indicators launcher tools webpreview; do
+      "$MOC_BIN" $INC_FLAGS "$NATIVE_DIR/$hdr.h" -o "$NATIVE_DIR/$hdr.moc"
+    done
+
+    $CXX -x c++ -std=c++20 -fPIC -shared -O2 -Wall -Wextra -Werror=return-type \
+      -DISLAND_PYTHON_BIN='"${pythonEnv}/bin/python3"' \
+      $INC_FLAGS \
+      "$NATIVE_DIR/plugin.cpp" -o "$NATIVE_DIR/libislandglass.so" \
+      $LIB_FLAGS -Wl,-z,relro,-z,now
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/plasma/plasmoids/com.arvin.dynamicisland"
+    cp -r com.arvin.dynamicisland/* "$out/share/plasma/plasmoids/com.arvin.dynamicisland/"
+    rm -f "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/ui/native/"*.moc
+    find "$out/share/plasma/plasmoids/com.arvin.dynamicisland" -name "__pycache__" -prune -exec rm -rf {} +
+    chmod 755 "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/ui/native/libislandglass.so"
+
+    mkdir -p "$out/bin" "$out/lib/systemd/user"
+    makeWrapper "${pythonEnv}/bin/python3" "$out/bin/island-resource-guard" \
+      --add-flags "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/code/resource_guard.py"
+
+    substitute systemd/island-resource-guard.service.in \
+      "$out/lib/systemd/user/island-resource-guard.service" \
+      --replace-fail "@RESOURCE_GUARD_PY@" "$out/share/plasma/plasmoids/com.arvin.dynamicisland/contents/code/resource_guard.py" \
+      --replace-fail "/usr/bin/python3" "${pythonEnv}/bin/python3"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dynamic Island plasmoid, system safelock, and Wayland glass bridge for KDE Plasma 6";
+    homepage = "https://github.com/Efon845939/the-island-of-linux";
+    changelog = "https://github.com/Efon845939/the-island-of-linux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ Efon845939 ];
+    mainProgram = "island-resource-guard";
+    platforms = lib.platforms.linux;
+  };
+})
