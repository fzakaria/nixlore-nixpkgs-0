From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fyrox-project-manager: init at 1.0.1
Date: Thu, 26 Mar 2026 12:54:59 +0000
Message-ID: <503737.patch.bc5c758308ac@nixpkgs.nixlore.dev>
In-Reply-To: <503737@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737/commits/bc5c758308ac9ef3b4e8c835a722c8ae4dfd3504
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fy/fyrox-project-manager/package.nix      | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fy/fyrox-project-manager/package.nix

diff --git a/pkgs/by-name/fy/fyrox-project-manager/package.nix b/pkgs/by-name/fy/fyrox-project-manager/package.nix
new file mode 100644
index 000000000000..5524d7587eb5
--- /dev/null
+++ b/pkgs/by-name/fy/fyrox-project-manager/package.nix
@@ -0,0 +1,61 @@
+{
+  fyrox-project-manager-unwrapped,
+  lib,
+  makeWrapper,
+  makeDesktopItem,
+  buildPackages,
+  stdenvNoCC,
+}:
+let
+  unwrapped = fyrox-project-manager-unwrapped;
+in
+stdenvNoCC.mkDerivation {
+  pname = "fyrox-project-manager";
+  inherit (unwrapped) version meta;
+
+  dontUnpack = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe unwrapped} $out/bin/fyrox-project-manager \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          buildPackages.pkg-config
+          buildPackages.rustc
+          buildPackages.cargo
+        ]
+      } \
+      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath unwrapped.buildInputs} \
+      --suffix PKG_CONFIG_PATH : ${lib.makeSearchPathOutput "dev" "lib/pkgconfig" unwrapped.buildInputs}
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [
+        "Development"
+        "IDE"
+      ];
+      comment = "Fyrox project manager";
+      desktopName = "Fyrox";
+      exec = "fyrox-project-manager";
+      keywords = [
+        "Development"
+        "IDE"
+        "Game development"
+        "Game engine"
+      ];
+      icon = "${unwrapped}/share/icons/hicolor/128x128/apps/fyrox.png";
+      name = "fyrox-project-manager";
+      terminal = false;
+    })
+  ];
+}
