From: "raducu427" <marius-catalin.raducan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sweet plasma style theme for kde
Date: Tue, 18 Aug 2026 21:51:21 +0000
Message-ID: <554080.patch.8927202f36ae@nixpkgs.nixlore.dev>
In-Reply-To: <554080@nixpkgs.nixlore.dev>
References: <554080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554080/commits/8927202f36ae2d9052b51fc8dc1c3d209a6902cc
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sweet-kde/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sk/sweet-kde/package.nix

diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
new file mode 100644
index 000000000000..efbd106bbd75
--- /dev/null
+++ b/pkgs/by-name/sk/sweet-kde/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "sweet-kde";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = "Sweet-kde";
+    rev = "9f311e1497c749c5463007dcaf15c06376b4db5f";
+    hash = "sha256-rGDXRZiIddn2t8mVQNdwpe/loe+9IIe++E7BGu42AKA=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p plasma/desktoptheme/Sweet
+    mv dialogs plasma/desktoptheme/Sweet/dialogs
+    mv icons plasma/desktoptheme/Sweet/icons
+    mv preview plasma/desktoptheme/Sweet/preview
+    mv widgets plasma/desktoptheme/Sweet/widgets
+    mv colors plasma/desktoptheme/Sweet/colors
+    mv metadata.desktop plasma/desktoptheme/Sweet/metadata.desktop
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -d $out/share
+    cp -r plasma $out/share
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Sweet plasma style theme";
+    homepage = "https://github.com/EliverLara/Sweet-kde";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.raducu42 ];
+    platforms = lib.platforms.all;
+  };
+}
