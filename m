From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] persistent-evdev: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:04 +0000
Message-ID: <486114.patch.1fb604182f77@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/1fb604182f77a3e8860eb01ba8c06088482408d6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pe/persistent-evdev/package.nix | 57 +++++++++++++++++++
 pkgs/servers/persistent-evdev/default.nix    | 59 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 57 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/pe/persistent-evdev/package.nix
 delete mode 100644 pkgs/servers/persistent-evdev/default.nix

diff --git a/pkgs/by-name/pe/persistent-evdev/package.nix b/pkgs/by-name/pe/persistent-evdev/package.nix
new file mode 100644
index 000000000000..309a2f749980
--- /dev/null
+++ b/pkgs/by-name/pe/persistent-evdev/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  udevCheckHook,
+}:
+
+python3Packages.buildPythonPackage {
+  pname = "persistent-evdev";
+  version = "unstable-2022-05-07";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "aiberia";
+    repo = "persistent-evdev";
+    rev = "52bf246464e09ef4e6f2e1877feccc7b9feba164";
+    hash = "sha256-d0i6DL/qgDELet4ew2lyVqzd9TApivRxL3zA3dcsQXY=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    evdev
+    pyudev
+  ];
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  postPatch = ''
+    patchShebangs bin/persistent-evdev.py
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/persistent-evdev.py $out/bin
+
+    mkdir -p $out/etc/udev/rules.d
+    cp udev/60-persistent-input-uinput.rules $out/etc/udev/rules.d
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/aiberia/persistent-evdev";
+    description = "Persistent virtual input devices for qemu/libvirt/evdev hotplug support";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lodi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "persistent-evdev.py";
+  };
+}
diff --git a/pkgs/servers/persistent-evdev/default.nix b/pkgs/servers/persistent-evdev/default.nix
deleted file mode 100644
index d7fd26d134b3..000000000000
--- a/pkgs/servers/persistent-evdev/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  evdev,
-  pyudev,
-  udevCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "persistent-evdev";
-  version = "unstable-2022-05-07";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "aiberia";
-    repo = pname;
-    rev = "52bf246464e09ef4e6f2e1877feccc7b9feba164";
-    sha256 = "d0i6DL/qgDELet4ew2lyVqzd9TApivRxL3zA3dcsQXY=";
-  };
-
-  propagatedBuildInputs = [
-    evdev
-    pyudev
-  ];
-
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  postPatch = ''
-    patchShebangs bin/persistent-evdev.py
-  '';
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp bin/persistent-evdev.py $out/bin
-
-    mkdir -p $out/etc/udev/rules.d
-    cp udev/60-persistent-input-uinput.rules $out/etc/udev/rules.d
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/aiberia/persistent-evdev";
-    description = "Persistent virtual input devices for qemu/libvirt/evdev hotplug support";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lodi ];
-    platforms = lib.platforms.linux;
-    mainProgram = "persistent-evdev.py";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb314c9241a7..2331737d0c8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2039,8 +2039,6 @@ with pkgs;
 
   unify = with python3Packages; toPythonApplication unify;
 
-  persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
-
   inherit (import ../development/libraries/libsbsms pkgs)
     libsbsms
     libsbsms_2_0_2
