From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] lenovo-legion: move to by-name
Date: Sat, 31 Jan 2026 21:26:48 +0000
Message-ID: <485734.patch.437fe2ff4802@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/437fe2ff4802258510e9df305bc69ce96f718da5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix    | 74 +++++++++++++++++++
 pkgs/os-specific/linux/lenovo-legion/app.nix | 75 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 74 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/le/lenovo-legion/package.nix
 delete mode 100644 pkgs/os-specific/linux/lenovo-legion/app.nix

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
new file mode 100644
index 000000000000..e712e5e11f47
--- /dev/null
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  libxcb,
+  python3,
+  nix-update-script,
+  qt6,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lenovo-legion-app";
+  version = "0.0.20-unstable-2025-07-11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "johnfanv2";
+    repo = "LenovoLegionLinux";
+    rev = "f559df04cc0705b2b181dfd0404110a4d1d6e2a9";
+    hash = "sha256-WXGDlykH6aBUVotmDcGZ8Y/zC8iBAv57u3hXRnfTaSo=";
+  };
+
+  sourceRoot = "${src.name}/python/legion_linux";
+
+  build-system = with python3.pkgs; [
+    setuptools
+    qt6.wrapQtAppsHook
+  ];
+
+  dependencies = with python3.pkgs; [
+    pyqt6
+    qt6.qtbase
+    argcomplete
+    pillow
+    pyyaml
+    darkdetect
+    libxcb
+  ];
+
+  postPatch = ''
+    # only fixup application (legion-linux-gui), service (legiond) currently not installed so do not fixup
+    # version
+    substituteInPlace ./setup.cfg \
+      --replace-fail "_VERSION" "${builtins.head (lib.splitString "-" version)}"
+
+    # /etc
+    substituteInPlace ./legion_linux/legion.py \
+      --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
+
+    # /usr
+    substituteInPlace ./legion_linux/legion_gui.desktop \
+      --replace-fail "Icon=/usr/share/pixmaps/legion_logo.png" "Icon=legion_logo"
+  '';
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Utility to control Lenovo Legion laptop";
+    homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
+    license = lib.licenses.gpl2Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      ulrikstrid
+      logger
+      chn
+    ];
+    mainProgram = "legion_gui";
+  };
+}
diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
deleted file mode 100644
index ec001847516f..000000000000
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  libxcb,
-  wrapQtAppsHook,
-  python3,
-  nix-update-script,
-  qtbase,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "lenovo-legion-app";
-  version = "0.0.20-unstable-2025-07-11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "johnfanv2";
-    repo = "LenovoLegionLinux";
-    rev = "f559df04cc0705b2b181dfd0404110a4d1d6e2a9";
-    hash = "sha256-WXGDlykH6aBUVotmDcGZ8Y/zC8iBAv57u3hXRnfTaSo=";
-  };
-
-  sourceRoot = "${src.name}/python/legion_linux";
-
-  build-system = with python3.pkgs; [
-    setuptools
-    wrapQtAppsHook
-  ];
-
-  dependencies = with python3.pkgs; [
-    pyqt6
-    qtbase
-    argcomplete
-    pillow
-    pyyaml
-    darkdetect
-    libxcb
-  ];
-
-  postPatch = ''
-    # only fixup application (legion-linux-gui), service (legiond) currently not installed so do not fixup
-    # version
-    substituteInPlace ./setup.cfg \
-      --replace-fail "_VERSION" "${builtins.head (lib.splitString "-" version)}"
-
-    # /etc
-    substituteInPlace ./legion_linux/legion.py \
-      --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
-
-    # /usr
-    substituteInPlace ./legion_linux/legion_gui.desktop \
-      --replace-fail "Icon=/usr/share/pixmaps/legion_logo.png" "Icon=legion_logo"
-  '';
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    description = "Utility to control Lenovo Legion laptop";
-    homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
-    license = lib.licenses.gpl2Only;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      ulrikstrid
-      logger
-      chn
-    ];
-    mainProgram = "legion_gui";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 421c28bb7532..48d013b1fc56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10350,8 +10350,6 @@ with pkgs;
 
   lemonbar-xft = callPackage ../applications/window-managers/lemonbar/xft.nix { };
 
-  lenovo-legion = qt6Packages.callPackage ../os-specific/linux/lenovo-legion/app.nix { };
-
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
   libreoffice = hiPrio libreoffice-still;
