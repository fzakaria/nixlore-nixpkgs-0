From: "Erin" <79354991+oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sabaki: init at 0.60.2
Date: Fri, 16 Oct 2026 21:14:13 +0000
Message-ID: <574987.patch.eff7a4c1cf87@nixpkgs.nixlore.dev>
In-Reply-To: <574987@nixpkgs.nixlore.dev>
References: <574987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574987/commits/eff7a4c1cf873673a88982abbb76d2222dadf289
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabaki/package.nix | 92 ++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/sa/sabaki/package.nix

diff --git a/pkgs/by-name/sa/sabaki/package.nix b/pkgs/by-name/sa/sabaki/package.nix
new file mode 100644
index 000000000000..fae3aad1413d
--- /dev/null
+++ b/pkgs/by-name/sa/sabaki/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  electron,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "sabaki";
+  version = "0.60.2";
+
+  src = fetchFromGitHub {
+    owner = "SabakiHQ";
+    repo = "Sabaki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DoP5KZiaf+HYwbmg/im5UawkVwPg1rTVrX3ox5GZc9s=";
+  };
+
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-KalPH3nGccAnLMGm+mNEmQEt/ucszbYdBoE0VWJqlEk=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run bundle
+
+    # electron dist needs to be writable for electron fuses
+    cp -r '${electron.dist}' electron-dist
+    chmod -R u+w electron-dist
+
+    ./node_modules/.bin/electron-builder \
+      --dir \
+      -c.electronDist=electron-dist \
+      -c.electronVersion='${electron.version}'
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/sabaki
+    cp dist/*-unpacked/resources/app.asar $out/share/sabaki/
+    install -Dm644 logo.png $out/share/icons/hicolor/512x512/apps/sabaki.png
+
+    makeWrapper '${lib.getExe electron}' "$out/bin/sabaki" \
+      --add-flags "$out/share/sabaki/app.asar" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sabaki";
+      desktopName = "Sabaki";
+      comment = "Go/Baduk/Weiqi board and SGF editor";
+      exec = "sabaki %U";
+      icon = "sabaki";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+      mimeTypes = [ "application/x-go-sgf" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An elegant Go board and SGF editor for a more civilized age";
+    homepage = "https://github.com/SabakiHQ/Sabaki";
+    changelog = "https://github.com/SabakiHQ/Sabaki/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ oati ];
+    mainProgram = "sabaki";
+  };
+})
