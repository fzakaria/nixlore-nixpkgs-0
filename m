From: "Sebastian Wendel" <nixpkgs.aiX5ph@srx.digital>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cangaroo: init at 0.10.0
Date: Sun, 29 Mar 2026 19:50:23 +0000
Message-ID: <504791.patch.8d1e63a7068e@nixpkgs.nixlore.dev>
In-Reply-To: <504791@nixpkgs.nixlore.dev>
References: <504791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504791/commits/8d1e63a7068eecbf7a50b828e16752767d00de6f
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cangaroo/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ca/cangaroo/package.nix

diff --git a/pkgs/by-name/ca/cangaroo/package.nix b/pkgs/by-name/ca/cangaroo/package.nix
new file mode 100644
index 000000000000..60f9d512522c
--- /dev/null
+++ b/pkgs/by-name/ca/cangaroo/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  stdenv,
+  pkg-config,
+  libnl,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cangaroo";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenAutoDiagLabs";
+    repo = "CANgaroo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5RHcnCCz1iQEZgWuONBixIBZnSz2YsbGsiWPvMBI81s=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    qt6.qtcharts
+    qt6.qtserialport
+  ];
+
+  buildInputs = [
+    libnl
+    qt6.qtcharts
+    qt6.qtserialport
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install bin/cangaroo -Dt $out/bin
+    substituteInPlace cangaroo.desktop \
+      --replace-fail "Exec=/usr/bin/cangaroo" "Exec=$out/bin/cangaroo"
+    install cangaroo.desktop -Dt $out/share/applications
+    install src/assets/cangaroo.svg -Dt $out/share/icons/hicolor/scalable/apps
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source CAN bus analyzer";
+    homepage = "https://github.com/OpenAutoDiagLabs/CANgaroo";
+    changelog = "https://github.com/OpenAutoDiagLabs/CANgaroo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "cangaroo";
+    maintainers = with lib.maintainers; [ swendel ];
+    platforms = lib.platforms.linux;
+  };
+})
