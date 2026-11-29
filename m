From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sc-controller: move to sc-controller_0
Date: Sun, 29 Nov 2026 12:11:50 +0000
Message-ID: <595005.patch.69133b96d2ea@nixpkgs.nixlore.dev>
In-Reply-To: <595005@nixpkgs.nixlore.dev>
References: <595005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595005/commits/69133b96d2ea12eb2b4ff84ba2de5bc67033925c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sc/sc-controller/package.nix     | 113 ------------------
 .../sc/sc-controller/scc_osd_keyboard.patch   |  21 ----
 pkgs/by-name/sc/sc-controller_0/package.nix   | 113 ++++++++++++++++++
 .../sc/sc-controller_0/scc_osd_keyboard.patch |  21 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 136 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/by-name/sc/sc-controller/package.nix
 delete mode 100644 pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
 create mode 100644 pkgs/by-name/sc/sc-controller_0/package.nix
 create mode 100644 pkgs/by-name/sc/sc-controller_0/scc_osd_keyboard.patch

diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
deleted file mode 100644
index bbdc47f65bf7..000000000000
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  python3,
-  python3Packages,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  gtk3,
-  gobject-introspection,
-  libappindicator,
-  librsvg,
-  bluez,
-  linuxHeaders,
-  libx11,
-  libxext,
-  libxfixes,
-  libusb1,
-  udev,
-  udevCheckHook,
-  gtk-layer-shell,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "sc-controller";
-  version = "0.7.6";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "C0rn3j";
-    repo = "sc-controller";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zxQiVLqpiKogrq1fEWwn3gJ2S9x7k2C7YE2kT+41X2o=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    gtk3
-    libappindicator
-    librsvg
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      evdev
-      pygobject3
-      pylibacl
-      vdf
-      ioctl-opt
-    ]
-    ++ [
-      gtk-layer-shell
-      python3Packages.libusb1
-    ];
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-    python3Packages.libusb1
-    python3Packages.toml
-  ];
-
-  patches = [ ./scc_osd_keyboard.patch ];
-
-  postPatch = ''
-    substituteInPlace scc/paths.py --replace sys.prefix "'$out'"
-    substituteInPlace scc/uinput.py --replace /usr/include ${linuxHeaders}/include
-    substituteInPlace scc/device_monitor.py --replace "find_library('bluetooth')" "'libbluetooth.so.3'"
-  '';
-
-  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
-    libx11
-    libxext
-    libxfixes
-    libusb1
-    udev
-    bluez
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-  '';
-
-  postFixup = ''
-    (
-      # scc runs these scripts as programs. (See find_binary() in scc/tools.py.)
-      cd $out/lib/python*/site-packages/scc/x11
-      patchPythonScript scc-autoswitch-daemon.py
-      patchPythonScript scc-osd-daemon.py
-    )
-  '';
-
-  preCheck = ''
-    # Fix for tests not finding native libraries
-    ln -s build/lib.*/*.so -t .
-  '';
-
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://github.com/C0rn3j/sc-controller";
-    # donations: https://www.patreon.com/kozec
-    description = "User-mode driver and GUI for Steam Controller and other controllers";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      rnhmjoj
-    ];
-  };
-})
diff --git a/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch b/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
deleted file mode 100644
index d27cb76de393..000000000000
--- a/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/scc/bin/scc_osd_keyboard.py b/scc/bin/scc_osd_keyboard.py
-index 832d6e0..29e0cda 100755
---- a/scc/bin/scc_osd_keyboard.py
-+++ b/scc/bin/scc_osd_keyboard.py
-@@ -5,7 +5,7 @@ def sigint(*a):
- 	print("\n*break*")
- 	sys.exit(0)
- 
--if __name__ == "__main__":
-+def main():
- 	signal.signal(signal.SIGINT, sigint)
- 
- 	import gi
-@@ -23,3 +23,6 @@ if __name__ == "__main__":
- 		sys.exit(1)
- 	k.run()
- 	sys.exit(k.get_exit_code())
-+
-+if __name__ == "__main__":
-+	main()
-
diff --git a/pkgs/by-name/sc/sc-controller_0/package.nix b/pkgs/by-name/sc/sc-controller_0/package.nix
new file mode 100644
index 000000000000..bbdc47f65bf7
--- /dev/null
+++ b/pkgs/by-name/sc/sc-controller_0/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  python3,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gtk3,
+  gobject-introspection,
+  libappindicator,
+  librsvg,
+  bluez,
+  linuxHeaders,
+  libx11,
+  libxext,
+  libxfixes,
+  libusb1,
+  udev,
+  udevCheckHook,
+  gtk-layer-shell,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sc-controller";
+  version = "0.7.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "C0rn3j";
+    repo = "sc-controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zxQiVLqpiKogrq1fEWwn3gJ2S9x7k2C7YE2kT+41X2o=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    gtk3
+    libappindicator
+    librsvg
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      evdev
+      pygobject3
+      pylibacl
+      vdf
+      ioctl-opt
+    ]
+    ++ [
+      gtk-layer-shell
+      python3Packages.libusb1
+    ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.libusb1
+    python3Packages.toml
+  ];
+
+  patches = [ ./scc_osd_keyboard.patch ];
+
+  postPatch = ''
+    substituteInPlace scc/paths.py --replace sys.prefix "'$out'"
+    substituteInPlace scc/uinput.py --replace /usr/include ${linuxHeaders}/include
+    substituteInPlace scc/device_monitor.py --replace "find_library('bluetooth')" "'libbluetooth.so.3'"
+  '';
+
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
+    libx11
+    libxext
+    libxfixes
+    libusb1
+    udev
+    bluez
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
+  '';
+
+  postFixup = ''
+    (
+      # scc runs these scripts as programs. (See find_binary() in scc/tools.py.)
+      cd $out/lib/python*/site-packages/scc/x11
+      patchPythonScript scc-autoswitch-daemon.py
+      patchPythonScript scc-osd-daemon.py
+    )
+  '';
+
+  preCheck = ''
+    # Fix for tests not finding native libraries
+    ln -s build/lib.*/*.so -t .
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/C0rn3j/sc-controller";
+    # donations: https://www.patreon.com/kozec
+    description = "User-mode driver and GUI for Steam Controller and other controllers";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      rnhmjoj
+    ];
+  };
+})
diff --git a/pkgs/by-name/sc/sc-controller_0/scc_osd_keyboard.patch b/pkgs/by-name/sc/sc-controller_0/scc_osd_keyboard.patch
new file mode 100644
index 000000000000..d27cb76de393
--- /dev/null
+++ b/pkgs/by-name/sc/sc-controller_0/scc_osd_keyboard.patch
@@ -0,0 +1,21 @@
+diff --git a/scc/bin/scc_osd_keyboard.py b/scc/bin/scc_osd_keyboard.py
+index 832d6e0..29e0cda 100755
+--- a/scc/bin/scc_osd_keyboard.py
++++ b/scc/bin/scc_osd_keyboard.py
+@@ -5,7 +5,7 @@ def sigint(*a):
+ 	print("\n*break*")
+ 	sys.exit(0)
+ 
+-if __name__ == "__main__":
++def main():
+ 	signal.signal(signal.SIGINT, sigint)
+ 
+ 	import gi
+@@ -23,3 +23,6 @@ if __name__ == "__main__":
+ 		sys.exit(1)
+ 	k.run()
+ 	sys.exit(k.get_exit_code())
++
++if __name__ == "__main__":
++	main()
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c62c649d4c9d..9ef503d585aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9731,6 +9731,8 @@ with pkgs;
 
   sane-drivers = callPackage ../applications/graphics/sane/drivers.nix { };
 
+  sc-controller = sc-controller_0;
+
   selinuxPackages = recurseIntoAttrs (callPackage ../os-specific/linux/selinux { });
 
   snscrape = with python3Packages; toPythonApplication snscrape;
