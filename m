From: "Andy3153" <andy3153@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beammp-launcher: init at 2.7.0
Date: Tue, 02 Sep 2025 13:38:59 +0000
Message-ID: <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
In-Reply-To: <439559@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559/commits/65f42173f17014e6255fd8806e52595de61a1bb0
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beammp-launcher: hardcode derivation attributes

beammp-launcher: use finalAttrs instead of rec

beammp-launcher: used `strictDeps` to better determine dependencies

beammp-launcher: 2.5.1 -> 2.6.3

beammp-launcher: 2.6.3 -> 2.6.4

beammp-launcher: 2.6.4 -> 2.7.0
---
 pkgs/by-name/be/beammp-launcher/package.nix | 69 +++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/be/beammp-launcher/package.nix

diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
new file mode 100644
index 000000000000..6ef83abe354b
--- /dev/null
+++ b/pkgs/by-name/be/beammp-launcher/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  copyDesktopItems,
+  installShellFiles,
+  makeDesktopItem,
+
+  cmake,
+  curl,
+  httplib,
+  nlohmann_json,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "beammp-launcher";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "BeamMP";
+    repo = "BeamMP-Launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+qdDGOLds2j00BRijFAZ8DMrnjvigs+z+w9+wbitJno=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    installShellFiles
+
+    cmake
+  ];
+
+  buildInputs = [
+    curl
+    httplib
+    nlohmann_json
+    openssl
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [ "Game" ];
+      comment = "Launcher for the BeamMP mod for BeamNG.drive";
+      desktopName = "BeamMP-Launcher";
+      exec = "BeamMP-Launcher";
+      name = "BeamMP-Launcher";
+      terminal = true;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    installBin "BeamMP-Launcher"
+    copyDesktopItems
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Launcher for the BeamMP mod for BeamNG.drive";
+    homepage = "https://github.com/BeamMP/BeamMP-Launcher";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "BeamMP-Launcher";
+    maintainers = [ lib.maintainers.Andy3153 ];
+    platforms = lib.platforms.linux;
+  };
+})
