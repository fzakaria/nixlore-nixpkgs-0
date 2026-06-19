From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] power-platform-toolbox: init at 1.2.2
Date: Fri, 19 Jun 2026 09:03:15 +0000
Message-ID: <533232.patch.086323fbad82@nixpkgs.nixlore.dev>
In-Reply-To: <533232@nixpkgs.nixlore.dev>
References: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232/commits/086323fbad82326f67df4cb26f9626672aad978f
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-sonnet-4.6)
---
 .../po/power-platform-toolbox/package.nix     | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/po/power-platform-toolbox/package.nix

diff --git a/pkgs/by-name/po/power-platform-toolbox/package.nix b/pkgs/by-name/po/power-platform-toolbox/package.nix
new file mode 100644
index 000000000000..1011de30613e
--- /dev/null
+++ b/pkgs/by-name/po/power-platform-toolbox/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+
+let
+  pname = "power-platform-toolbox";
+  version = "1.2.2";
+
+  src = fetchurl {
+    url = "https://github.com/PowerPlatformToolBox/desktop-app/releases/download/v${version}/Power-Platform-ToolBox-${version}-x86_64-linux.AppImage";
+    hash = "sha256-Pgf6JqBmTSsThhqJZ0KC8UNuSj77s+mT2cYlVaevr+4=";
+  };
+
+  appimageContents = appimageTools.extractType1 {
+    inherit pname version src;
+  };
+in
+(appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/powerplatform-toolbox.desktop -T $out/share/applications/${pname}.desktop
+    install -Dm444 ${appimageContents}/powerplatform-toolbox.png -T $out/share/icons/hicolor/512x512/apps/${pname}.png
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' "Exec=${pname}" \
+      --replace-fail 'Icon=powerplatform-toolbox' "Icon=${pname}"
+
+    wrapProgram $out/bin/${pname} \
+      --set ELECTRON_OZONE_PLATFORM_HINT x11
+  '';
+
+  meta = {
+    description = "Desktop app for managing Microsoft Power Platform resources";
+    homepage = "https://www.powerplatformtoolbox.com";
+    downloadPage = "https://github.com/PowerPlatformToolBox/desktop-app/releases";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mbwilding ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "power-platform-toolbox";
+  };
+}).overrideAttrs
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+  }
