From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airlock: init at 1.3.0
Date: Mon, 31 Aug 2026 14:41:49 +0000
Message-ID: <558423.patch.dbb3cf702d4f@nixpkgs.nixlore.dev>
In-Reply-To: <558423@nixpkgs.nixlore.dev>
References: <558423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558423/commits/dbb3cf702d4f59d80da3250978854f0adaf78e7e
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/ai/airlock/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ai/airlock/package.nix

diff --git a/pkgs/by-name/ai/airlock/package.nix b/pkgs/by-name/ai/airlock/package.nix
new file mode 100644
index 000000000000..556f0e332bfd
--- /dev/null
+++ b/pkgs/by-name/ai/airlock/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  quickshell,
+  wlr-randr,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "airlock";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AstraSuite";
+    repo = "Airlock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sSYL/7IBtxp6GPfqV0lDGlIz4JMD70dyA4szeJXceh0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ASTRA_AIRLOCK_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "INSTALL_QSCONFDIR" "${placeholder "out"}/etc/xdg/quickshell/astra-airlock")
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          quickshell
+          wlr-randr
+        ]
+      }
+      --prefix QML2_IMPORT_PATH : "$out/lib/qt6/qml"
+      --set CAELESTIA_GREETER_DIR "$out/etc/xdg/quickshell/astra-airlock"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "astra-airlock --version";
+    };
+  };
+
+  meta = {
+    description = "Greetd frontend for Caelestia Shell";
+    homepage = "https://github.com/AstraSuite/Airlock";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "astra-airlock";
+    platforms = lib.platforms.linux;
+  };
+})
