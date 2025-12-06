From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] elegant-sddm: move to by-name/
Date: Sat, 06 Dec 2025 02:25:41 +0000
Message-ID: <468303.patch.36ed9f62508a@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/36ed9f62508a07a74491dde83470ac181f3011e5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elegant-sddm/package.nix  | 66 ++++++++++++++++++++++
 pkgs/data/themes/elegant-sddm/default.nix | 67 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 66 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/el/elegant-sddm/package.nix
 delete mode 100644 pkgs/data/themes/elegant-sddm/default.nix

diff --git a/pkgs/by-name/el/elegant-sddm/package.nix b/pkgs/by-name/el/elegant-sddm/package.nix
new file mode 100644
index 000000000000..dc5ac6d4638e
--- /dev/null
+++ b/pkgs/by-name/el/elegant-sddm/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  formats,
+  stdenvNoCC,
+  fetchFromGitHub,
+  libsForQt5,
+  /*
+    An example of how you can override the background with a NixOS wallpaper
+    *
+    *  environment.systemPackages = [
+    *    (pkgs.elegant-sddm.override {
+    *      themeConfig.General = {
+             background = "${pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom.gnomeFilePath}";
+    *      };
+    *    })
+    *  ];
+  */
+  themeConfig ? null,
+}:
+
+let
+  user-cfg = (formats.ini { }).generate "theme.conf.user" themeConfig;
+in
+
+stdenvNoCC.mkDerivation {
+  pname = "elegant-sddm";
+  version = "unstable-2024-02-08";
+
+  src = fetchFromGitHub {
+    owner = "surajmandalcell";
+    repo = "Elegant-sddm";
+    rev = "3102e880f46a1b72c929d13cd0a3fb64f973952a";
+    hash = "sha256-yn0fTYsdZZSOcaYlPCn8BUIWeFIKcTI1oioTWqjYunQ=";
+  };
+
+  dontWrapQtApps = true;
+  propagatedBuildInputs = [
+    libsForQt5.qtgraphicaleffects
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/sddm/themes"
+    cp -r Elegant/ "$out/share/sddm/themes/Elegant"
+  ''
+  + (lib.optionalString (lib.isAttrs themeConfig) ''
+    ln -sf ${user-cfg} $out/share/sddm/themes/Elegant/theme.conf.user
+  '')
+  + ''
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    mkdir -p $out/nix-support
+
+    echo ${libsForQt5.qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
+  '';
+
+  meta = {
+    description = "Sleek and stylish SDDM theme crafted in QML";
+    homepage = "https://github.com/surajmandalcell/Elegant-sddm";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/data/themes/elegant-sddm/default.nix b/pkgs/data/themes/elegant-sddm/default.nix
deleted file mode 100644
index 56545c77c843..000000000000
--- a/pkgs/data/themes/elegant-sddm/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  formats,
-  stdenvNoCC,
-  fetchFromGitHub,
-  qtgraphicaleffects,
-  /*
-    An example of how you can override the background with a NixOS wallpaper
-    *
-    *  environment.systemPackages = [
-    *    (pkgs.elegant-sddm.override {
-    *      themeConfig.General = {
-             background = "${pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom.gnomeFilePath}";
-    *      };
-    *    })
-    *  ];
-  */
-  themeConfig ? null,
-}:
-
-let
-  user-cfg = (formats.ini { }).generate "theme.conf.user" themeConfig;
-in
-
-stdenvNoCC.mkDerivation {
-  pname = "elegant-sddm";
-  version = "unstable-2024-02-08";
-
-  src = fetchFromGitHub {
-    owner = "surajmandalcell";
-    repo = "Elegant-sddm";
-    rev = "3102e880f46a1b72c929d13cd0a3fb64f973952a";
-    hash = "sha256-yn0fTYsdZZSOcaYlPCn8BUIWeFIKcTI1oioTWqjYunQ=";
-  };
-
-  propagatedBuildInputs = [
-    qtgraphicaleffects
-  ];
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/share/sddm/themes"
-    cp -r Elegant/ "$out/share/sddm/themes/Elegant"
-  ''
-  + (lib.optionalString (lib.isAttrs themeConfig) ''
-    ln -sf ${user-cfg} $out/share/sddm/themes/Elegant/theme.conf.user
-  '')
-  + ''
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    mkdir -p $out/nix-support
-
-    echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
-  '';
-
-  meta = with lib; {
-    description = "Sleek and stylish SDDM theme crafted in QML";
-    homepage = "https://github.com/surajmandalcell/Elegant-sddm";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2418debd980b..73691b798745 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9817,8 +9817,6 @@ with pkgs;
 
   libuuid = if stdenv.hostPlatform.isLinux then util-linuxMinimal else null;
 
-  elegant-sddm = libsForQt5.callPackage ../data/themes/elegant-sddm { };
-
   error-inject = recurseIntoAttrs (callPackages ../os-specific/linux/error-inject { });
 
   ffado = callPackage ../os-specific/linux/ffado { };
