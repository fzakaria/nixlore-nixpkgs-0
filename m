From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] winbox3: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:12 +0000
Message-ID: <483842.patch.05fdd11b7da9@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/05fdd11b7da91faa9c85beab1bfd9bc9d3368aa1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wi/winbox3/package.nix | 78 +++++++++++++++++++++++++++++
 pkgs/tools/admin/winbox/default.nix | 77 ----------------------------
 pkgs/top-level/all-packages.nix     |  3 --
 3 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/wi/winbox3/package.nix
 delete mode 100644 pkgs/tools/admin/winbox/default.nix

diff --git a/pkgs/by-name/wi/winbox3/package.nix b/pkgs/by-name/wi/winbox3/package.nix
new file mode 100644
index 000000000000..f9687ca6785c
--- /dev/null
+++ b/pkgs/by-name/wi/winbox3/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  wineWowPackages,
+}:
+
+let
+  wine = wineWowPackages.stable;
+  # The icon is also from the winbox AUR package (see above).
+  icon = fetchurl {
+    name = "winbox.png";
+    url = "https://aur.archlinux.org/cgit/aur.git/plain/winbox.png?h=winbox";
+    hash = "sha256-YD6u2N+1thRnEsXO6AHm138fRda9XEtUX5+EGTg004A=";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "winbox";
+  version = "3.43";
+
+  src = fetchurl (
+    if (wine.meta.mainProgram == "wine64") then
+      {
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox64.exe";
+        hash = "sha256-W0HPUf2B6NCCaH9rUiFZz0q6IubfjtxIZyHU4JUHtuk=";
+      }
+    else
+      {
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox.exe";
+        hash = "sha256-pAOOTgmjQoXI2o2MKTDuOOpb7q0rb/zWATDNyAMOLms=";
+      }
+  );
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,libexec,share/pixmaps}
+
+    ln -s "${icon}" "$out/share/pixmaps/winbox.png"
+
+    makeWrapper ${lib.getExe wine} $out/bin/winbox \
+      --add-flags $src
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "winbox";
+      desktopName = "Winbox";
+      comment = "GUI administration for Mikrotik RouterOS";
+      exec = "winbox";
+      icon = "winbox";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
+    description = "Graphical configuration utility for RouterOS-based devices";
+    homepage = "https://mikrotik.com";
+    downloadPage = "https://mikrotik.com/download";
+    changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "winbox";
+    maintainers = with lib.maintainers; [ yrd ];
+  };
+})
diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
deleted file mode 100644
index 752522c436c8..000000000000
--- a/pkgs/tools/admin/winbox/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  copyDesktopItems,
-  makeDesktopItem,
-  makeBinaryWrapper,
-  wine,
-}:
-
-let
-  # The icon is also from the winbox AUR package (see above).
-  icon = fetchurl {
-    name = "winbox.png";
-    url = "https://aur.archlinux.org/cgit/aur.git/plain/winbox.png?h=winbox";
-    hash = "sha256-YD6u2N+1thRnEsXO6AHm138fRda9XEtUX5+EGTg004A=";
-  };
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "winbox";
-  version = "3.43";
-
-  src = fetchurl (
-    if (wine.meta.mainProgram == "wine64") then
-      {
-        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox64.exe";
-        hash = "sha256-W0HPUf2B6NCCaH9rUiFZz0q6IubfjtxIZyHU4JUHtuk=";
-      }
-    else
-      {
-        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox.exe";
-        hash = "sha256-pAOOTgmjQoXI2o2MKTDuOOpb7q0rb/zWATDNyAMOLms=";
-      }
-  );
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    copyDesktopItems
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,libexec,share/pixmaps}
-
-    ln -s "${icon}" "$out/share/pixmaps/winbox.png"
-
-    makeWrapper ${lib.getExe wine} $out/bin/winbox \
-      --add-flags $src
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "winbox";
-      desktopName = "Winbox";
-      comment = "GUI administration for Mikrotik RouterOS";
-      exec = "winbox";
-      icon = "winbox";
-      categories = [ "Utility" ];
-    })
-  ];
-
-  meta = {
-    description = "Graphical configuration utility for RouterOS-based devices";
-    homepage = "https://mikrotik.com";
-    downloadPage = "https://mikrotik.com/download";
-    changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    mainProgram = "winbox";
-    maintainers = with lib.maintainers; [ yrd ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c1865e2018e..954a9fa90031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1066,9 +1066,6 @@ with pkgs;
   waydroid-nftables = waydroid.override { withNftables = true; };
 
   winbox = winbox3;
-  winbox3 = callPackage ../tools/admin/winbox {
-    wine = wineWowPackages.stable;
-  };
 
   yabridge = callPackage ../tools/audio/yabridge {
     wine = wineWowPackages.yabridge;
