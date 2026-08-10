From: "yonix" <wizen.sacha.sja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photogimp: init at 3.1
Date: Mon, 10 Aug 2026 12:20:25 +0000
Message-ID: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
In-Reply-To: <551111@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111/commits/5a9ff9f29922b2530d56c601b970e65470e8cda0
X-GitHub-Login: Yonnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photogimp/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ph/photogimp/package.nix

diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
new file mode 100644
index 000000000000..cafa5065cfa0
--- /dev/null
+++ b/pkgs/by-name/ph/photogimp/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gimp,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "photogimp";
+  version = "3.1";
+  src = fetchFromGitHub {
+    owner = "Diolinux";
+    repo = "PhotoGIMP";
+    tag = finalAttrs.version;
+    hash = "sha256-524lsDRmahWXXP9/cfk2ia+7K6xNFTdoYXO8UUsLP/o=";
+  };
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  postPatch = ''
+    substituteInPlace .config/GIMP/3.0/theme.css \
+      --replace-fail "file:///app/" "file://${gimp}/"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/photogimp
+    cp -r .config/GIMP/3.0/. $out/share/photogimp/
+
+    mkdir -p $out/share/icons
+    cp -r .local/share/icons/. $out/share/icons/
+
+    makeWrapper ${gimp}/bin/gimp $out/bin/photogimp \
+      --run '
+        PHOTOGIMP_DIR="''${XDG_CONFIG_HOME:-$HOME/.config}/PhotoGIMP/3.0"
+        if [ ! -d "$PHOTOGIMP_DIR" ]; then
+          mkdir -p "$PHOTOGIMP_DIR"
+          cp -r --no-preserve=mode '"$out"'/share/photogimp/* "$PHOTOGIMP_DIR/"
+          chmod -R +w "$PHOTOGIMP_DIR"
+        fi
+        export GIMP3_DIRECTORY="$PHOTOGIMP_DIR"
+      '
+
+    runHook postInstall
+  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = "photogimp";
+      exec = "photogimp %U";
+      icon = "photogimp";
+      comment = "A patch for GIMP 3+ for Adobe Photoshop users";
+      desktopName = "PhotoGIMP";
+      genericName = "Image Editor";
+      categories = [
+        "Graphics"
+        "2DGraphics"
+        "RasterGraphics"
+      ];
+    })
+  ];
+  meta = {
+    description = "A patch for GIMP 3+ for Adobe Photoshop users";
+    homepage = "https://github.com/Diolinux/PhotoGIMP";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "photogimp";
+    maintainers = with lib.maintainers; [ Yonnix ];
+    platforms = lib.platforms.linux;
+  };
+})
