From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] notion-electron: init at 2.1.0
Date: Sun, 31 May 2026 14:52:18 +0000
Message-ID: <526380.patch.433c0b9367fa@nixpkgs.nixlore.dev>
In-Reply-To: <526380@nixpkgs.nixlore.dev>
References: <526380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526380/commits/433c0b9367fa6f1a9617d728a8fe8bf789166da0
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 76 +++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/no/notion-electron/package.nix

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
new file mode 100644
index 000000000000..c32770607641
--- /dev/null
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  electron,
+  imagemagick,
+}:
+
+buildNpmPackage rec {
+  pname = "notion-electron";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "anechunaev";
+    repo = "notion-electron";
+    rev = "v${version}";
+    hash = "sha256-pFPGkE2XwlBEbitl0OatfQAht1TmcErnVMZCFYjwZ8I=";
+  };
+
+  npmDepsHash = "sha256-EMY7Y95bp12+jLn5Wv6x134utA0LFqldP/d8zHrs/RI=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    imagemagick
+  ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  dontNpmBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "notion-electron %U";
+      icon = "notion-electron";
+      desktopName = "Notion";
+      comment = "Notion Electron Wrapper";
+      type = "Application";
+      categories = [ "Office" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/notion-electron
+    mkdir -p $out/bin
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+
+    # Copy the code
+    cp -r . $out/lib/notion-electron/
+
+    # Convert the SVG logo
+    magick assets/logo.svg -resize 256x256 $out/share/icons/hicolor/256x256/apps/notion-electron.png
+
+    # Create the wrapper
+    makeWrapper ${electron}/bin/electron $out/bin/notion-electron \
+      --add-flags "--class=notion-electron" \
+      --add-flags "$out/lib/notion-electron"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Enhanced Notion Desktop client for Linux";
+    homepage = "https://github.com/anechunaev/notion-electron";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Mowerick ];
+    platforms = lib.platforms.linux;
+    mainProgram = "notion-electron";
+  };
+}
