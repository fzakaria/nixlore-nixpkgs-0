From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drawy: init at 1.0.0-alpha-unstable-2025-11-17
Date: Sat, 15 Nov 2025 23:08:31 +0000
Message-ID: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
In-Reply-To: <462071@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071/commits/70f8fa6e126842d93425e7828fda35cff28463eb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawy/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/dr/drawy/package.nix

diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
new file mode 100644
index 000000000000..dffa47955ffe
--- /dev/null
+++ b/pkgs/by-name/dr/drawy/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "drawy";
+  version = "1.0.0-alpha-unstable-2025-11-17";
+
+  src = fetchFromGitHub {
+    owner = "Prayag2";
+    repo = "drawy";
+    rev = "ca02b66a9615c45c78f2e29839a40c1e5bf8f71c";
+    hash = "sha256-PzIeyhF/1wKD6JyybNRzruuxzSKJZvIq+L7X0rrcQUY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = with qt6; [
+    qtbase
+    qttools
+  ];
+
+  postInstall = ''
+    for size in 16 32 256 512; do
+      install -D --mode=644 \
+        "$src"/assets/logo-$size.png \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/drawy.png"
+    done
+
+    install -D --mode=644 \
+      "$src"/assets/logo.svg \
+      "$out"/share/icons/hicolor/scalable/apps/drawy.svg
+
+    install -D --mode=644 \
+      "$src"/deploy/appimage/AppDir/usr/share/applications/drawy.desktop \
+      --target-directory="$out"/share/applications
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Handy and infinite brainstorming tool";
+    homepage = "https://github.com/Prayag2/drawy";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      yiyu
+      quarterstar
+    ];
+    mainProgram = "drawy";
+    platforms = lib.platforms.all;
+  };
+}
