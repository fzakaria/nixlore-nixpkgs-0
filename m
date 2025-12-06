From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] chili-sddm: move to by-name/
Date: Sat, 06 Dec 2025 02:25:44 +0000
Message-ID: <468303.patch.bfd769eb9f72@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/bfd769eb9f7291af5e77b277e0df05744cfbfbc2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-chili-theme/package.nix | 62 ++++++++++++++++++++
 pkgs/data/themes/chili-sddm/default.nix      | 62 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/sd/sddm-chili-theme/package.nix
 delete mode 100644 pkgs/data/themes/chili-sddm/default.nix

diff --git a/pkgs/by-name/sd/sddm-chili-theme/package.nix b/pkgs/by-name/sd/sddm-chili-theme/package.nix
new file mode 100644
index 000000000000..a08e87b6982e
--- /dev/null
+++ b/pkgs/by-name/sd/sddm-chili-theme/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  themeConfig ? { },
+}:
+let
+  customToString = x: if builtins.isBool x then lib.boolToString x else toString x;
+  configLines = lib.mapAttrsToList (name: value: lib.nameValuePair name value) themeConfig;
+  configureTheme =
+    "cp theme.conf theme.conf.orig \n"
+    + (lib.concatMapStringsSep "\n" (
+      configLine:
+      "grep -q '^${configLine.name}=' theme.conf || echo '${configLine.name}=' >> \"$1\"\n"
+      + "sed -i -e 's/^${configLine.name}=.*$/${configLine.name}=${
+        lib.escape [ "/" "&" "\\" ] (customToString configLine.value)
+      }/' theme.conf"
+    ) configLines);
+in
+stdenv.mkDerivation {
+  pname = "sddm-chili-theme";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "MarianArlt";
+    repo = "sddm-chili";
+    rev = "6516d50176c3b34df29003726ef9708813d06271";
+    sha256 = "036fxsa7m8ymmp3p40z671z163y6fcsa9a641lrxdrw225ssq5f3";
+  };
+
+  propagatedBuildInputs = [
+    libsForQt5.qtgraphicaleffects
+  ];
+
+  dontWrapQtApps = true;
+
+  preInstall = configureTheme;
+
+  postInstall = ''
+    mkdir -p $out/share/sddm/themes/chili
+
+    mv * $out/share/sddm/themes/chili/
+  '';
+
+  postFixup = ''
+    mkdir -p $out/nix-support
+
+    echo ${libsForQt5.qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
+  '';
+  meta = with lib; {
+    license = licenses.gpl3;
+    maintainers = with lib.maintainers; [ sents ];
+    homepage = "https://github.com/MarianArlt/sddm-chili";
+    description = "Chili login theme for SDDM";
+    longDescription = ''
+      Chili is hot, just like a real chili!
+      Spice up the login experience for your users, your family and yourself.
+      Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
+    '';
+  };
+}
diff --git a/pkgs/data/themes/chili-sddm/default.nix b/pkgs/data/themes/chili-sddm/default.nix
deleted file mode 100644
index cb6939b3d3e4..000000000000
--- a/pkgs/data/themes/chili-sddm/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtgraphicaleffects,
-  themeConfig ? { },
-}:
-let
-  customToString = x: if builtins.isBool x then lib.boolToString x else toString x;
-  configLines = lib.mapAttrsToList (name: value: lib.nameValuePair name value) themeConfig;
-  configureTheme =
-    "cp theme.conf theme.conf.orig \n"
-    + (lib.concatMapStringsSep "\n" (
-      configLine:
-      "grep -q '^${configLine.name}=' theme.conf || echo '${configLine.name}=' >> \"$1\"\n"
-      + "sed -i -e 's/^${configLine.name}=.*$/${configLine.name}=${
-        lib.escape [ "/" "&" "\\" ] (customToString configLine.value)
-      }/' theme.conf"
-    ) configLines);
-in
-stdenv.mkDerivation {
-  pname = "sddm-chili-theme";
-  version = "0.1.5";
-
-  src = fetchFromGitHub {
-    owner = "MarianArlt";
-    repo = "sddm-chili";
-    rev = "6516d50176c3b34df29003726ef9708813d06271";
-    sha256 = "036fxsa7m8ymmp3p40z671z163y6fcsa9a641lrxdrw225ssq5f3";
-  };
-
-  propagatedBuildInputs = [
-    qtgraphicaleffects
-  ];
-
-  dontWrapQtApps = true;
-
-  preInstall = configureTheme;
-
-  postInstall = ''
-    mkdir -p $out/share/sddm/themes/chili
-
-    mv * $out/share/sddm/themes/chili/
-  '';
-
-  postFixup = ''
-    mkdir -p $out/nix-support
-
-    echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
-  '';
-  meta = with lib; {
-    license = licenses.gpl3;
-    maintainers = with lib.maintainers; [ sents ];
-    homepage = "https://github.com/MarianArlt/sddm-chili";
-    description = "Chili login theme for SDDM";
-    longDescription = ''
-      Chili is hot, just like a real chili!
-      Spice up the login experience for your users, your family and yourself.
-      Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1216bf80ed3b..2dedc625a731 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10067,8 +10067,6 @@ with pkgs;
 
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
-  sddm-chili-theme = libsForQt5.callPackage ../data/themes/chili-sddm { };
-
   sgx-sdk = callPackage ../os-specific/linux/sgx/sdk { };
 
   sgx-psw = callPackage ../os-specific/linux/sgx/psw {
