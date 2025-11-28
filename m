From: "Domagoj" <a.domagoj@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apidog: init at 2.7.51
Date: Fri, 28 Nov 2025 22:35:25 +0000
Message-ID: <466083.patch.96d0fdcf5710@nixpkgs.nixlore.dev>
In-Reply-To: <466083@nixpkgs.nixlore.dev>
References: <466083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466083/commits/96d0fdcf5710dc2b953542538d1071ccd8237d64
X-GitHub-Login: DomagojAlaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apidog: init at 2.7.51
---
 pkgs/by-name/ap/apidog/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ap/apidog/package.nix

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
new file mode 100644
index 000000000000..0ba18226a5cc
--- /dev/null
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+}:
+
+let
+  pname = "apidog";
+  version = "2.7.51";
+
+  src = fetchurl {
+    url = "https://file-assets.apidog.com/download/${version}/Apidog-${version}.AppImage";
+    hash = "sha256-MEVnpzVRj0Mi+ZX9CVi5dyDlV3rxuSC5tYM03bqdw0Q=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "apidog";
+    exec = "apidog %U";
+    icon = "apidog";
+    desktopName = "Apidog";
+    comment = "All-in-One API Platform: Design, Debug, Mock, Test, and Document.";
+    categories = [
+      "Development"
+      "Utility"
+    ];
+    mimeTypes = [ "x-scheme-handler/apidog" ];
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.nss
+    pkgs.gtk3
+    pkgs.libx11
+    pkgs.libxcb
+    pkgs.libxrandr
+    pkgs.libxcomposite
+    pkgs.libxdamage
+    pkgs.libxfixes
+    pkgs.libxext
+    pkgs.libdbusmenu
+    pkgs.alsa-lib
+    pkgs.nodejs
+  ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/apidog.png \
+      $out/share/icons/hicolor/512x512/apps/apidog.png
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = with lib; {
+    description = "All-in-one API design, test, mock and documentation platform";
+    homepage = "https://apidog.com";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "apidog";
+    maintainers = with maintainers; [ DomagojAlaber ];
+  };
+}
