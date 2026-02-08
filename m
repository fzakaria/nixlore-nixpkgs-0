From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: rename from LycheeSlicer
Date: Sun, 08 Feb 2026 21:04:41 +0000
Message-ID: <488478.patch.84fc4ea7deb9@nixpkgs.nixlore.dev>
In-Reply-To: <488478@nixpkgs.nixlore.dev>
References: <488478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488478/commits/84fc4ea7deb940ef8c1818879bad2d18123b4526
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/ly/LycheeSlicer/package.nix | 61 ------------------------
 pkgs/by-name/ly/lycheeslicer/package.nix | 61 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 62 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/ly/LycheeSlicer/package.nix
 create mode 100644 pkgs/by-name/ly/lycheeslicer/package.nix

diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
deleted file mode 100644
index e4fb273697de..000000000000
--- a/pkgs/by-name/ly/LycheeSlicer/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  appimageTools,
-  fetchurl,
-  makeDesktopItem,
-  lib,
-  libxshmfence,
-  wayland,
-  wayland-protocols,
-}:
-let
-  pname = "LycheeSlicer";
-  version = "7.6.1";
-
-  src = fetchurl {
-    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
-    hash = "sha256-649Lf6bh1Saee0NrHZ+wqoOUgpy4lxMD2DV7lh6ZNik=";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "Lychee Slicer";
-    genericName = "Resin Slicer";
-    comment = "All-in-one 3D slicer for Resin and Filament";
-    desktopName = "LycheeSlicer";
-    noDisplay = false;
-    exec = "lychee";
-    terminal = false;
-    mimeTypes = [ "model/stl" ];
-    categories = [ "Graphics" ];
-    keywords = [
-      "STL"
-      "Slicer"
-      "Printing"
-    ];
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
-  '';
-
-  extraPkgs = _: [
-    libxshmfence
-    wayland
-    wayland-protocols
-  ];
-
-  meta = {
-    description = "All-in-one 3D slicer for resin and FDM printers";
-    homepage = "https://lychee.mango3d.io/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      tarinaky
-      ZachDavies
-    ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "LycheeSlicer";
-  };
-}
diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
new file mode 100644
index 000000000000..7bd68f32957f
--- /dev/null
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -0,0 +1,61 @@
+{
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  lib,
+  libxshmfence,
+  wayland,
+  wayland-protocols,
+}:
+let
+  pname = "lycheeslicer";
+  version = "7.6.1";
+
+  src = fetchurl {
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
+    hash = "sha256-649Lf6bh1Saee0NrHZ+wqoOUgpy4lxMD2DV7lh6ZNik=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "Lychee Slicer";
+    genericName = "Resin Slicer";
+    comment = "All-in-one 3D slicer for Resin and Filament";
+    desktopName = "LycheeSlicer";
+    noDisplay = false;
+    exec = "lychee";
+    terminal = false;
+    mimeTypes = [ "model/stl" ];
+    categories = [ "Graphics" ];
+    keywords = [
+      "STL"
+      "Slicer"
+      "Printing"
+    ];
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+  '';
+
+  extraPkgs = _: [
+    libxshmfence
+    wayland
+    wayland-protocols
+  ];
+
+  meta = {
+    description = "All-in-one 3D slicer for resin and FDM printers";
+    homepage = "https://lychee.mango3d.io/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      tarinaky
+      ZachDavies
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "LycheeSlicer";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..587e4e1f6d06 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1208,6 +1208,7 @@ mapAliases {
   lxde.lxsession = throw "'lxsession' has been moved to top-level. Use 'lxsession' directly"; # Added 2025-08-31
   lxde.lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # Added 2025-08-31
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
+  LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
