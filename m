From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] qogir-kde: move to by-name/
Date: Sat, 06 Dec 2025 02:25:40 +0000
Message-ID: <468303.patch.320b40b9d47d@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/320b40b9d47d74a796f796f0056fd2254bc2d59a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qogir-kde/package.nix  | 73 ++++++++++++++++++++++++++
 pkgs/data/themes/qogir-kde/default.nix | 73 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/qo/qogir-kde/package.nix
 delete mode 100644 pkgs/data/themes/qogir-kde/default.nix

diff --git a/pkgs/by-name/qo/qogir-kde/package.nix b/pkgs/by-name/qo/qogir-kde/package.nix
new file mode 100644
index 000000000000..51779fb4346e
--- /dev/null
+++ b/pkgs/by-name/qo/qogir-kde/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+# NOTE:
+#
+# In order to use the qogir sddm theme, the packages
+# kdePackages.plasma-desktop and kdePackages.qtsvg should be added to
+# the option services.displayManager.sddm.extraPackages of the sddm
+# module:
+#
+# environment.systemPackages = with pkgs; [
+#   qogir-kde
+# ];
+#
+# services.displayManager.sddm = {
+#     enable = true;
+#     package = pkgs.kdePackages.sddm;
+#     theme = "Qogir";
+#     extraPackages = with pkgs; [
+#       kdePackages.plasma-desktop
+#       kdePackages.qtsvg
+#     ];
+# };
+
+stdenvNoCC.mkDerivation {
+  pname = "qogir-kde";
+  version = "0-unstable-2024-12-21";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "qogir-kde";
+    rev = "31e7bbf94e905ef40d262d2bc6063156df252470";
+    hash = "sha256-zgXwYmpD31vs2Gyg21m0MdOkwqzSn6V21Kva+nvNeVI=";
+  };
+
+  postPatch = ''
+    patchShebangs install.sh
+
+    substituteInPlace install.sh \
+      --replace '$HOME/.local' $out \
+      --replace '$HOME/.config' $out/share
+
+    substituteInPlace sddm/*/Main.qml \
+      --replace /usr $out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids
+
+    name= HOME="$TMPDIR" ./install.sh --dest $out/share/themes
+
+    mkdir -p $out/share/sddm/themes
+    cp -a sddm/Qogir $out/share/sddm/themes/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Flat Design theme for KDE Plasma desktop";
+    homepage = "https://github.com/vinceliuice/Qogir-kde";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/data/themes/qogir-kde/default.nix b/pkgs/data/themes/qogir-kde/default.nix
deleted file mode 100644
index 51779fb4346e..000000000000
--- a/pkgs/data/themes/qogir-kde/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-# NOTE:
-#
-# In order to use the qogir sddm theme, the packages
-# kdePackages.plasma-desktop and kdePackages.qtsvg should be added to
-# the option services.displayManager.sddm.extraPackages of the sddm
-# module:
-#
-# environment.systemPackages = with pkgs; [
-#   qogir-kde
-# ];
-#
-# services.displayManager.sddm = {
-#     enable = true;
-#     package = pkgs.kdePackages.sddm;
-#     theme = "Qogir";
-#     extraPackages = with pkgs; [
-#       kdePackages.plasma-desktop
-#       kdePackages.qtsvg
-#     ];
-# };
-
-stdenvNoCC.mkDerivation {
-  pname = "qogir-kde";
-  version = "0-unstable-2024-12-21";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "qogir-kde";
-    rev = "31e7bbf94e905ef40d262d2bc6063156df252470";
-    hash = "sha256-zgXwYmpD31vs2Gyg21m0MdOkwqzSn6V21Kva+nvNeVI=";
-  };
-
-  postPatch = ''
-    patchShebangs install.sh
-
-    substituteInPlace install.sh \
-      --replace '$HOME/.local' $out \
-      --replace '$HOME/.config' $out/share
-
-    substituteInPlace sddm/*/Main.qml \
-      --replace /usr $out
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/plasma/plasmoids
-
-    name= HOME="$TMPDIR" ./install.sh --dest $out/share/themes
-
-    mkdir -p $out/share/sddm/themes
-    cp -a sddm/Qogir $out/share/sddm/themes/
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Flat Design theme for KDE Plasma desktop";
-    homepage = "https://github.com/vinceliuice/Qogir-kde";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61edfb3e85b1..2418debd980b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10436,8 +10436,6 @@ with pkgs;
 
   polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
 
-  qogir-kde = libsForQt5.callPackage ../data/themes/qogir-kde { };
-
   ricochet-refresh = callPackage ../by-name/ri/ricochet-refresh/package.nix {
     protobuf = protobuf_21; # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
   };
