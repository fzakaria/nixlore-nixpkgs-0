From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] cm-rgb: migrate to by-name
Date: Mon, 11 May 2026 22:15:56 +0000
Message-ID: <519173.patch.d9169df334cf@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/d9169df334cf73b218a9bdfdc5ecd8eaa6f4edcc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm-rgb/package.nix   | 59 +++++++++++++++++++++++++
 pkgs/tools/system/cm-rgb/default.nix | 64 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 59 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/cm/cm-rgb/package.nix
 delete mode 100644 pkgs/tools/system/cm-rgb/default.nix

diff --git a/pkgs/by-name/cm/cm-rgb/package.nix b/pkgs/by-name/cm/cm-rgb/package.nix
new file mode 100644
index 000000000000..ca0547700a14
--- /dev/null
+++ b/pkgs/by-name/cm/cm-rgb/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  atk,
+  gobject-introspection,
+  wrapGAppsHook3,
+  udevCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cm-rgb";
+  version = "0.3.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "gfduszynski";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-m0ZAjSLRzcjzygLEbvCiDd7krc1gRqTg1ZV4H/o2c68=";
+  };
+
+  nativeBuildInputs = [
+    atk
+
+    # Populate GI_TYPELIB_PATH
+    gobject-introspection
+    wrapGAppsHook3
+    udevCheckHook
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.click
+    python3Packages.hidapi
+    python3Packages.psutil
+    python3Packages.pygobject3
+  ];
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2516", ATTR{idProduct}=="0051", TAG+="uaccess"' \
+      > $out/etc/udev/rules.d/60-cm-rgb.rules
+  '';
+
+  meta = {
+    description = "Control AMD Wraith Prism RGB LEDs";
+    longDescription = ''
+      cm-rgb controls AMD Wraith Prism RGB LEDS.
+
+      To permit non-root accounts to use this utility on
+      NixOS, add this package to <literal>services.udev.packages</literal>
+      in <filename>configuration.nix</filename>.
+    '';
+    homepage = "https://github.com/gfduszynski/cm-rgb";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/system/cm-rgb/default.nix b/pkgs/tools/system/cm-rgb/default.nix
deleted file mode 100644
index 1a0510a646c9..000000000000
--- a/pkgs/tools/system/cm-rgb/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  atk,
-  gobject-introspection,
-  wrapGAppsHook3,
-  click,
-  hidapi,
-  psutil,
-  pygobject3,
-  udevCheckHook,
-  stdenv,
-}:
-
-buildPythonApplication rec {
-  pname = "cm-rgb";
-  version = "0.3.6";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "gfduszynski";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-m0ZAjSLRzcjzygLEbvCiDd7krc1gRqTg1ZV4H/o2c68=";
-  };
-
-  nativeBuildInputs = [
-    atk
-
-    # Populate GI_TYPELIB_PATH
-    gobject-introspection
-    wrapGAppsHook3
-    udevCheckHook
-  ];
-
-  propagatedBuildInputs = [
-    click
-    hidapi
-    psutil
-    pygobject3
-  ];
-
-  postInstall = ''
-    mkdir -p $out/etc/udev/rules.d
-    echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2516", ATTR{idProduct}=="0051", TAG+="uaccess"' \
-      > $out/etc/udev/rules.d/60-cm-rgb.rules
-  '';
-
-  meta = {
-    description = "Control AMD Wraith Prism RGB LEDs";
-    longDescription = ''
-      cm-rgb controls AMD Wraith Prism RGB LEDS.
-
-      To permit non-root accounts to use this utility on
-      NixOS, add this package to <literal>services.udev.packages</literal>
-      in <filename>configuration.nix</filename>.
-    '';
-    homepage = "https://github.com/gfduszynski/cm-rgb";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c483a30362a8..001f6d749e26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8205,8 +8205,6 @@ with pkgs;
   };
   busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { };
 
-  cm-rgb = python3Packages.callPackage ../tools/system/cm-rgb { };
-
   conky = callPackage ../os-specific/linux/conky (
     {
       lua = lua5_4;
