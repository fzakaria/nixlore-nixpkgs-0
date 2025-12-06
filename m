From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] sddm-sugar-dark: move to by-name/
Date: Sat, 06 Dec 2025 02:25:43 +0000
Message-ID: <468303.patch.05a052bb12b9@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/05a052bb12b95b7b46446ed30319ded1de4066c1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-sugar-dark/package.nix  | 47 ++++++++++++++++++++
 pkgs/data/themes/sddm-sugar-dark/default.nix | 46 -------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/sd/sddm-sugar-dark/package.nix
 delete mode 100644 pkgs/data/themes/sddm-sugar-dark/default.nix

diff --git a/pkgs/by-name/sd/sddm-sugar-dark/package.nix b/pkgs/by-name/sd/sddm-sugar-dark/package.nix
new file mode 100644
index 000000000000..162f8e4ec266
--- /dev/null
+++ b/pkgs/by-name/sd/sddm-sugar-dark/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  formats,
+  libsForQt5,
+  themeConfig ? null,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sddm-sugar-dark";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "MarianArlt";
+    repo = "sddm-sugar-dark";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-C3qB9hFUeuT5+Dos2zFj5SyQegnghpoFV9wHvE9VoD8=";
+  };
+
+  dontWrapQtApps = true;
+
+  buildInputs = with libsForQt5.qt5; [ qtgraphicaleffects ];
+
+  installPhase =
+    let
+      iniFormat = formats.ini { };
+      configFile = iniFormat.generate "" { General = themeConfig; };
+
+      basePath = "$out/share/sddm/themes/sugar-dark";
+    in
+    ''
+      mkdir -p ${basePath}
+      cp -r $src/* ${basePath}
+    ''
+    + lib.optionalString (themeConfig != null) ''
+      ln -sf ${configFile} ${basePath}/theme.conf.user
+    '';
+
+  meta = {
+    description = "Dark SDDM theme from the sugar family";
+    homepage = "https://github.com/MarianArlt/sddm-sugar-dark";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ danid3v ];
+  };
+})
diff --git a/pkgs/data/themes/sddm-sugar-dark/default.nix b/pkgs/data/themes/sddm-sugar-dark/default.nix
deleted file mode 100644
index 0f10a916cf95..000000000000
--- a/pkgs/data/themes/sddm-sugar-dark/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  pkgs,
-  lib,
-  stdenvNoCC,
-  themeConfig ? null,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "sddm-sugar-dark";
-  version = "1.2";
-
-  src = pkgs.fetchFromGitHub {
-    owner = "MarianArlt";
-    repo = "sddm-sugar-dark";
-    rev = "v${version}";
-    hash = "sha256-C3qB9hFUeuT5+Dos2zFj5SyQegnghpoFV9wHvE9VoD8=";
-  };
-
-  dontWrapQtApps = true;
-
-  buildInputs = with pkgs.libsForQt5.qt5; [ qtgraphicaleffects ];
-
-  installPhase =
-    let
-      iniFormat = pkgs.formats.ini { };
-      configFile = iniFormat.generate "" { General = themeConfig; };
-
-      basePath = "$out/share/sddm/themes/sugar-dark";
-    in
-    ''
-      mkdir -p ${basePath}
-      cp -r $src/* ${basePath}
-    ''
-    + lib.optionalString (themeConfig != null) ''
-      ln -sf ${configFile} ${basePath}/theme.conf.user
-    '';
-
-  meta = {
-    description = "Dark SDDM theme from the sugar family";
-    homepage = "https://github.com/${src.owner}/${pname}";
-    license = lib.licenses.gpl3;
-
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ danid3v ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1999e75e8e5..1216bf80ed3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10069,8 +10069,6 @@ with pkgs;
 
   sddm-chili-theme = libsForQt5.callPackage ../data/themes/chili-sddm { };
 
-  sddm-sugar-dark = libsForQt5.callPackage ../data/themes/sddm-sugar-dark { };
-
   sgx-sdk = callPackage ../os-specific/linux/sgx/sdk { };
 
   sgx-psw = callPackage ../os-specific/linux/sgx/psw {
