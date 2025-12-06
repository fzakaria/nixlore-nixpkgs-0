From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] sddm-astronaut: move to by-name/
Date: Sat, 06 Dec 2025 02:25:42 +0000
Message-ID: <468303.patch.b032e318615f@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/b032e318615ff8fc26da289dfc945f2e560de9fe
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix  | 63 +++++++++++++++++++++
 pkgs/data/themes/sddm-astronaut/default.nix | 61 --------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 63 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/sd/sddm-astronaut/package.nix
 delete mode 100644 pkgs/data/themes/sddm-astronaut/default.nix

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
new file mode 100644
index 000000000000..330c0ca4f122
--- /dev/null
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  kdePackages,
+  formats,
+  themeConfig ? null,
+  embeddedTheme ? "astronaut",
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "sddm-astronaut";
+  version = "1.0-unstable-2025-01-05";
+
+  src = fetchFromGitHub {
+    owner = "Keyitdev";
+    repo = "sddm-astronaut-theme";
+    rev = "11c0bf6147bbea466ce2e2b0559e9a9abdbcc7c3";
+    hash = "sha256-gBSz+k/qgEaIWh1Txdgwlou/Lfrfv3ABzyxYwlrLjDk=";
+  };
+
+  dontWrapQtApps = true;
+
+  propagatedBuildInputs = with kdePackages; [
+    qtsvg
+    qtmultimedia
+    qtvirtualkeyboard
+  ];
+
+  installPhase =
+    let
+      iniFormat = formats.ini { };
+      configFile = iniFormat.generate "" { General = themeConfig; };
+
+      basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
+      sedString = "ConfigFile=Themes/";
+    in
+    ''
+      mkdir -p ${basePath}
+      cp -r $src/* ${basePath}
+    ''
+    + lib.optionalString (embeddedTheme != "astronaut") ''
+
+      # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
+      # ConfigFile=Themes/astronaut.conf.
+      sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
+    ''
+    + lib.optionalString (themeConfig != null) ''
+      chmod u+w ${basePath}/Themes/
+      ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
+    '';
+
+  meta = {
+    description = "Modern looking qt6 sddm theme";
+    homepage = "https://github.com/${src.owner}/${src.repo}";
+    license = lib.licenses.gpl3;
+
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      danid3v
+      uxodb
+    ];
+  };
+}
diff --git a/pkgs/data/themes/sddm-astronaut/default.nix b/pkgs/data/themes/sddm-astronaut/default.nix
deleted file mode 100644
index 21bf75833449..000000000000
--- a/pkgs/data/themes/sddm-astronaut/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  pkgs,
-  lib,
-  stdenvNoCC,
-  themeConfig ? null,
-  embeddedTheme ? "astronaut",
-}:
-stdenvNoCC.mkDerivation rec {
-  pname = "sddm-astronaut";
-  version = "1.0-unstable-2025-01-05";
-
-  src = pkgs.fetchFromGitHub {
-    owner = "Keyitdev";
-    repo = "sddm-astronaut-theme";
-    rev = "11c0bf6147bbea466ce2e2b0559e9a9abdbcc7c3";
-    hash = "sha256-gBSz+k/qgEaIWh1Txdgwlou/Lfrfv3ABzyxYwlrLjDk=";
-  };
-
-  dontWrapQtApps = true;
-
-  propagatedBuildInputs = with pkgs.kdePackages; [
-    qtsvg
-    qtmultimedia
-    qtvirtualkeyboard
-  ];
-
-  installPhase =
-    let
-      iniFormat = pkgs.formats.ini { };
-      configFile = iniFormat.generate "" { General = themeConfig; };
-
-      basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
-      sedString = "ConfigFile=Themes/";
-    in
-    ''
-      mkdir -p ${basePath}
-      cp -r $src/* ${basePath}
-    ''
-    + lib.optionalString (embeddedTheme != "astronaut") ''
-
-      # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
-      # ConfigFile=Themes/astronaut.conf.
-      sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
-    ''
-    + lib.optionalString (themeConfig != null) ''
-      chmod u+w ${basePath}/Themes/
-      ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
-    '';
-
-  meta = {
-    description = "Modern looking qt6 sddm theme";
-    homepage = "https://github.com/${src.owner}/${src.repo}";
-    license = lib.licenses.gpl3;
-
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      danid3v
-      uxodb
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73691b798745..c1999e75e8e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10067,8 +10067,6 @@ with pkgs;
 
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
-  sddm-astronaut = qt6Packages.callPackage ../data/themes/sddm-astronaut { };
-
   sddm-chili-theme = libsForQt5.callPackage ../data/themes/chili-sddm { };
 
   sddm-sugar-dark = libsForQt5.callPackage ../data/themes/sddm-sugar-dark { };
