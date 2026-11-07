From: "raducu427" <marius-catalin.raducan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sweet-kde: init at 0-unstable-2025-04-25
Date: Sat, 07 Nov 2026 07:47:51 +0000
Message-ID: <584324.patch.88c5e1a8bffc@nixpkgs.nixlore.dev>
In-Reply-To: <584324@nixpkgs.nixlore.dev>
References: <584324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584324/commits/88c5e1a8bffcad8e30aa8e669c9f16e4467901a1
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweet-kde/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/sw/sweet-kde/package.nix

diff --git a/pkgs/by-name/sw/sweet-kde/package.nix b/pkgs/by-name/sw/sweet-kde/package.nix
new file mode 100644
index 000000000000..c1f476b5cdc6
--- /dev/null
+++ b/pkgs/by-name/sw/sweet-kde/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "sweet-kde";
+  version = "0-unstable-2025-04-25";
+  __structuredAttrs = true;
+  strictDeps = true;
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = "Sweet-kde";
+    rev = "9f311e1497c749c5463007dcaf15c06376b4db5f";
+    hash = "sha256-rGDXRZiIddn2t8mVQNdwpe/loe+9IIe++E7BGu42AKA=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/share/plasma/desktoptheme/Sweet"
+    cp -rd dialogs icons preview widgets colors metadata.desktop -t "$out/share/plasma/desktoptheme/Sweet"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Sweet plasma style theme";
+    homepage = "https://github.com/EliverLara/Sweet-kde";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.raducu427 ];
+    platforms = lib.platforms.all;
+  };
+}
