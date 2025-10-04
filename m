From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] whitesur-kde: migrate to by-name, move out of top-level
Date: Sat, 04 Oct 2025 16:24:57 +0000
Message-ID: <448571.patch.2a0a311a4d5c@nixpkgs.nixlore.dev>
In-Reply-To: <448571@nixpkgs.nixlore.dev>
References: <448571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448571/commits/2a0a311a4d5cfe772c6cf13b6b6e4279e509c378
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whitesur-kde/package.nix  | 78 +++++++++++++++++++++++
 pkgs/data/themes/whitesur-kde/default.nix | 78 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/wh/whitesur-kde/package.nix
 delete mode 100644 pkgs/data/themes/whitesur-kde/default.nix

diff --git a/pkgs/by-name/wh/whitesur-kde/package.nix b/pkgs/by-name/wh/whitesur-kde/package.nix
new file mode 100644
index 000000000000..3c42179c86a0
--- /dev/null
+++ b/pkgs/by-name/wh/whitesur-kde/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+# NOTE:
+#
+# In order to use the whitesur sddm themes, the packages
+# kdePackages.plasma-desktop and kdePackages.qtsvg should be added to
+# the option services.displayManager.sddm.extraPackages of the sddm
+# module:
+#
+# environment.systemPackages = with pkgs; [
+#   whitesur-kde
+# ];
+#
+# services.displayManager.sddm = {
+#     enable = true;
+#     package = pkgs.kdePackages.sddm;
+#     theme = "WhiteSur-dark";
+#     extraPackages = with pkgs; [
+#       kdePackages.plasma-desktop
+#       kdePackages.qtsvg
+#     ];
+# };
+
+stdenvNoCC.mkDerivation rec {
+  pname = "whitesur-kde";
+  version = "2024-11-18";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "whitesur-kde";
+    rev = version;
+    hash = "sha256-052mKpf8e5pSecMzaWB3McOZ/uAqp/XGJjcVWnlKPLE=";
+  };
+
+  postPatch = ''
+    patchShebangs install.sh sddm/install.sh
+
+    substituteInPlace install.sh \
+      --replace-fail '[ "$UID" -eq "$ROOT_UID" ]' true \
+      --replace-fail /usr $out \
+      --replace-fail '"$HOME"/.Xresources' $out/doc/.Xresources
+
+    substituteInPlace sddm/install.sh \
+      --replace-fail '[ "$UID" -eq "$ROOT_UID" ]' true \
+      --replace-fail /usr $out \
+      --replace-fail 'REO_DIR="$(cd $(dirname $0) && pwd)"' 'REO_DIR=sddm'
+
+    substituteInPlace sddm/*/Main.qml \
+      --replace-fail /usr $out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/doc
+    name= ./install.sh
+
+    mkdir -p $out/share/sddm/themes
+    sddm/install.sh
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "MacOS big sur like theme for KDE Plasma desktop";
+    homepage = "https://github.com/vinceliuice/WhiteSur-kde";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
deleted file mode 100644
index 3c42179c86a0..000000000000
--- a/pkgs/data/themes/whitesur-kde/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gitUpdater,
-}:
-
-# NOTE:
-#
-# In order to use the whitesur sddm themes, the packages
-# kdePackages.plasma-desktop and kdePackages.qtsvg should be added to
-# the option services.displayManager.sddm.extraPackages of the sddm
-# module:
-#
-# environment.systemPackages = with pkgs; [
-#   whitesur-kde
-# ];
-#
-# services.displayManager.sddm = {
-#     enable = true;
-#     package = pkgs.kdePackages.sddm;
-#     theme = "WhiteSur-dark";
-#     extraPackages = with pkgs; [
-#       kdePackages.plasma-desktop
-#       kdePackages.qtsvg
-#     ];
-# };
-
-stdenvNoCC.mkDerivation rec {
-  pname = "whitesur-kde";
-  version = "2024-11-18";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "whitesur-kde";
-    rev = version;
-    hash = "sha256-052mKpf8e5pSecMzaWB3McOZ/uAqp/XGJjcVWnlKPLE=";
-  };
-
-  postPatch = ''
-    patchShebangs install.sh sddm/install.sh
-
-    substituteInPlace install.sh \
-      --replace-fail '[ "$UID" -eq "$ROOT_UID" ]' true \
-      --replace-fail /usr $out \
-      --replace-fail '"$HOME"/.Xresources' $out/doc/.Xresources
-
-    substituteInPlace sddm/install.sh \
-      --replace-fail '[ "$UID" -eq "$ROOT_UID" ]' true \
-      --replace-fail /usr $out \
-      --replace-fail 'REO_DIR="$(cd $(dirname $0) && pwd)"' 'REO_DIR=sddm'
-
-    substituteInPlace sddm/*/Main.qml \
-      --replace-fail /usr $out
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/doc
-    name= ./install.sh
-
-    mkdir -p $out/share/sddm/themes
-    sddm/install.sh
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "MacOS big sur like theme for KDE Plasma desktop";
-    homepage = "https://github.com/vinceliuice/WhiteSur-kde";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9613d2de991..25ba47ff97ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10891,8 +10891,6 @@ with pkgs;
 
   tex-gyre-math = callPackages ../data/fonts/tex-gyre-math { };
 
-  whitesur-kde = kdePackages.callPackage ../data/themes/whitesur-kde { };
-
   xkeyboard_config = xkeyboard-config;
 
   xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
