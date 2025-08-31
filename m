From: "Bruno Pacheco" <spiwocoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coil64: init at 2.3.37
Date: Sun, 31 Aug 2025 05:03:52 +0000
Message-ID: <438805.patch.1e12e068055a@nixpkgs.nixlore.dev>
In-Reply-To: <438805@nixpkgs.nixlore.dev>
References: <438805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438805/commits/1e12e068055afad1d967439e3080a51959dd9e53
X-GitHub-Login: spiwocoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coil64/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/co/coil64/package.nix

diff --git a/pkgs/by-name/co/coil64/package.nix b/pkgs/by-name/co/coil64/package.nix
new file mode 100644
index 000000000000..079edccd6d87
--- /dev/null
+++ b/pkgs/by-name/co/coil64/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libsForQt5,
+  makeDesktopItem,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coil64";
+  version = "2.3.37";
+
+  src = fetchFromGitHub {
+    owner = "radioacoustick";
+    repo = "Coil64";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7wV3wpNKNGXlWKOE/610npNGkrMlQYbwVXkacAivAE4=";
+  };
+
+  buildInputs = [
+    libsForQt5.qt5.qtbase
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 Coil64 -t $out/bin
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qmake
+  ];
+
+  passthru.updateScript = nix-update-script {};
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Coil64";
+      exec = "Coil64";
+      desktopName = "Coil64";
+      genericName = "Coil inductance calculator";
+      categories = [
+        "Application"
+        "Utility"
+      ];
+      terminal = false;
+    })
+  ];
+  meta = {
+    description = "Freeware coil inductance calculator for radio frequency coils";
+    mainProgram = "Coil64";
+    homepage = "https://coil32.net/";
+    maintainers = with lib.maintainers; [
+      spiwocoal
+    ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+  };
+})
