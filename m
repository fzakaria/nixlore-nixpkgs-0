From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usb-modeswitch-data: refactor into its own package
Date: Wed, 28 Jan 2026 00:35:16 +0000
Message-ID: <484584.patch.ea1ea85d2998@nixpkgs.nixlore.dev>
In-Reply-To: <484584@nixpkgs.nixlore.dev>
References: <484584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484584/commits/ea1ea85d29985ce87c8bb4e04853eedc2ac0adb3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../us/usb-modeswitch-data/package.nix        | 46 +++++++++++++++++++
 pkgs/by-name/us/usb-modeswitch/data.nix       | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/us/usb-modeswitch-data/package.nix
 delete mode 100644 pkgs/by-name/us/usb-modeswitch/data.nix

diff --git a/pkgs/by-name/us/usb-modeswitch-data/package.nix b/pkgs/by-name/us/usb-modeswitch-data/package.nix
new file mode 100644
index 000000000000..348ff4fa7fee
--- /dev/null
+++ b/pkgs/by-name/us/usb-modeswitch-data/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  fetchurl,
+  tcl,
+  usb-modeswitch,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "usb-modeswitch-data";
+  version = "20251207";
+
+  src = fetchurl {
+    url = "https://www.draisberghof.de/usb_modeswitch/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-C7EtZK7l5GfDGvYaU/uCj/eqWcVKgsqF7u3kxWkL+mY=";
+  };
+
+  doInstallCheck = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "DESTDIR=$(out)"
+  ];
+
+  postPatch =
+    # bash
+    ''
+      substituteInPlace 40-usb_modeswitch.rules \
+        --replace-fail "usb_modeswitch" "${usb-modeswitch}/lib/udev/usb_modeswitch"
+
+      # Fix issue reported by udevadm verify
+      sed -i 's/,,/,/g' 40-usb_modeswitch.rules
+    '';
+
+  # we add tcl here so we can patch in support for new devices by dropping config into
+  # the usb_modeswitch.d directory
+  nativeBuildInputs = [
+    tcl
+    udevCheckHook
+  ];
+
+  meta = {
+    description = "Device database and the rules file for 'multi-mode' USB devices";
+    inherit (usb-modeswitch.meta) license maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/us/usb-modeswitch/data.nix b/pkgs/by-name/us/usb-modeswitch/data.nix
deleted file mode 100644
index 348ff4fa7fee..000000000000
--- a/pkgs/by-name/us/usb-modeswitch/data.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  tcl,
-  usb-modeswitch,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "usb-modeswitch-data";
-  version = "20251207";
-
-  src = fetchurl {
-    url = "https://www.draisberghof.de/usb_modeswitch/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-C7EtZK7l5GfDGvYaU/uCj/eqWcVKgsqF7u3kxWkL+mY=";
-  };
-
-  doInstallCheck = true;
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "DESTDIR=$(out)"
-  ];
-
-  postPatch =
-    # bash
-    ''
-      substituteInPlace 40-usb_modeswitch.rules \
-        --replace-fail "usb_modeswitch" "${usb-modeswitch}/lib/udev/usb_modeswitch"
-
-      # Fix issue reported by udevadm verify
-      sed -i 's/,,/,/g' 40-usb_modeswitch.rules
-    '';
-
-  # we add tcl here so we can patch in support for new devices by dropping config into
-  # the usb_modeswitch.d directory
-  nativeBuildInputs = [
-    tcl
-    udevCheckHook
-  ];
-
-  meta = {
-    description = "Device database and the rules file for 'multi-mode' USB devices";
-    inherit (usb-modeswitch.meta) license maintainers platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab11ab15070..adc51ae63b73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2156,8 +2156,6 @@ with pkgs;
 
   unify = with python3Packages; toPythonApplication unify;
 
-  usb-modeswitch-data = callPackage ../by-name/us/usb-modeswitch/data.nix { };
-
   persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
 
   inherit (import ../development/libraries/libsbsms pkgs)
