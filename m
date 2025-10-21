From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cruiser: init at 5.7.1
Date: Tue, 21 Oct 2025 12:35:29 +0000
Message-ID: <454192.patch.d35ea1b9a414@nixpkgs.nixlore.dev>
In-Reply-To: <454192@nixpkgs.nixlore.dev>
References: <454192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454192/commits/d35ea1b9a414a4a3a025e3b50fab0a9bd04b1707
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/devemux86/cruiser/releases/tag/5.7.1
---
 pkgs/by-name/cr/cruiser/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/cr/cruiser/package.nix

diff --git a/pkgs/by-name/cr/cruiser/package.nix b/pkgs/by-name/cr/cruiser/package.nix
new file mode 100644
index 000000000000..bb3d38d20e6b
--- /dev/null
+++ b/pkgs/by-name/cr/cruiser/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  jre,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cruiser";
+  version = "5.7.1";
+
+  src = fetchzip {
+    url = "https://github.com/devemux86/cruiser/releases/download/${finalAttrs.version}/cruiser-${finalAttrs.version}.zip";
+    hash = "sha256-nwT/0Vu3X0CktWytSaZRM00D45JzGU+jpYT/SDHfcWc=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Cruiser";
+      exec = "cruiser";
+      icon = "cruiser";
+      desktopName = "Cruiser";
+      genericName = "Map and Navigation";
+      categories = [
+        "Application"
+        "Maps"
+      ];
+      comment = "Map and navigation application using offline vector maps";
+      startupWMClass = "Cruiser";
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/java
+
+    cp -r $src/lib $src/cruiser.jar $out/share/java
+
+    makeWrapper ${lib.getExe jre} $out/bin/cruiser \
+      --add-flags "-jar $out/share/java/cruiser.jar"
+
+    # install icon
+    mkdir -p $out/share/icons/hicolor/512x512/apps/
+    cp $src/cruiser.png $out/share/icons/hicolor/512x512
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline route planning and navigation application";
+    homepage = "https://github.com/devemux86/cruiser";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ kilianar ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cruiser";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+})
