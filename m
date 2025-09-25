From: "Chrisopher A. Williamson" <contact@chrisaw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browseros: init at 0.25.0
Date: Thu, 25 Sep 2025 09:08:40 +0000
Message-ID: <445986.patch.2367e681caac@nixpkgs.nixlore.dev>
In-Reply-To: <445986@nixpkgs.nixlore.dev>
References: <445986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445986/commits/2367e681caacd1ebe119c9ce66a6faa70cd64566
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  2 +-
 pkgs/by-name/br/browseros/package.nix | 52 +++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/br/browseros/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f57083769cf7..07867b7b3b46 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4298,7 +4298,7 @@
     name = "Claas Augner";
   };
   cawilliamson = {
-    email = "home@chrisaw.com";
+    email = "contact@chrisaw.io";
     github = "cawilliamson";
     githubId = 1141769;
     matrix = "@cawilliamson:nixos.dev";
diff --git a/pkgs/by-name/br/browseros/package.nix b/pkgs/by-name/br/browseros/package.nix
new file mode 100644
index 000000000000..9be4f4a880c7
--- /dev/null
+++ b/pkgs/by-name/br/browseros/package.nix
@@ -0,0 +1,52 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  makeDesktopItem,
+  stdenv,
+  ...
+}:
+
+let
+  pname = "browseros";
+  version = "0.25.0";
+
+  desktopItem = makeDesktopItem {
+    name = "${pname}";
+    exec = "${pname}";
+    icon = "${pname}";
+    type = "Application";
+    desktopName = "BrowserOS";
+    categories = [
+      "Network"
+      "WebBrowser"
+    ];
+  };
+
+  src = fetchurl {
+    name = "browseros.AppImage";
+    sha256 = "sha256-Tgx6NylEea/zGODT/+6QfZX5ipVXguNNURa1vHilHSM=";
+    url = "https://github.com/browseros-ai/BrowserOS/releases/download/v${version}/BrowserOS_v${version}_x64.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname src version;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
+    cp ${desktopItem}/share/applications/* $out/share/applications
+    cp ${appimageContents}/usr/share/icons/hicolor/256x256/apps/${pname}.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+  '';
+
+  meta = {
+    homepage = "https://www.browseros.com";
+    description = "The Open source agentic browser";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.agpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ cawilliamson ];
+    mainProgram = "browseros";
+  };
+}
