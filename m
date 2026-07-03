From: "jose" <jc@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevna: init at 1.6.5
Date: Fri, 03 Jul 2026 05:43:06 +0000
Message-ID: <538033.patch.7f5f0ef80652@nixpkgs.nixlore.dev>
In-Reply-To: <538033@nixpkgs.nixlore.dev>
References: <538033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538033/commits/7f5f0ef806529d6b7aaab15a5667bd31f9cbea91
X-GitHub-Login: josecg23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevna/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/li/librevna/package.nix

diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
new file mode 100644
index 000000000000..b8c83bbaf6c6
--- /dev/null
+++ b/pkgs/by-name/li/librevna/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  git,
+  udev,
+  qt6,
+  libusb1,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation {
+  pname = "librevna";
+  version = "1.6.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jankae";
+    repo = "LibreVNA";
+    rev = "5fee370d4e56c30efaa0c6040a504bd01a63cc90";
+    hash = "sha256-uPVnjhbFXP1Z+pJuWDX4xqQGcmbJI8ElHq8fVXN0Qcc=";
+  };
+
+  nativeBuildInputs = [
+    git
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    qt6.qtsvg
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    udev
+    qt6.qtbase
+    libusb1
+  ];
+
+  preConfigure = ''
+    cd Software/PC_Application/LibreVNA-GUI
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 LibreVNA-GUI $out/bin/LibreVNA-GUI
+    install -Dm644 ../51-vna.rules $out/lib/udev/rules.d/51-vna.rules
+    install -Dm644 resources/librevna.svg $out/share/icons/hicolor/scalable/apps/librevna.svg
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "librevna";
+      desktopName = "LibreVNA GUI";
+      comment = "Vector Network Analyzer for LibreVNA board";
+      exec = "LibreVNA-GUI";
+      icon = "librevna";
+      terminal = false;
+      categories = [
+        "Science"
+        "Engineering"
+        "Electronics"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "GUI application for the LibreVNA vector network analyzer";
+    homepage = "https://github.com/jankae/LibreVNA";
+    maintainers = [ ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+  };
+}
