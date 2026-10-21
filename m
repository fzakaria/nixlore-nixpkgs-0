From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-fanatecff: install module via modules_install
Date: Wed, 21 Oct 2026 13:46:40 +0000
Message-ID: <576845.patch.29ba1bffb607@nixpkgs.nixlore.dev>
In-Reply-To: <576845@nixpkgs.nixlore.dev>
References: <576845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576845/commits/29ba1bffb607af6361cb0f66faa052ba7911bbe1
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/hid-fanatecff/default.nix           | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index 9c0d96a9d906..5972edbdc9cc 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -9,9 +9,6 @@
   nix-update-script,
 }:
 
-let
-  moduleDir = "lib/modules/${kernel.modDirVersion}/kernel/drivers/hid";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
   version = "0.2.3";
@@ -26,12 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   postPatch = ''
-    mkdir -p $out/{lib/udev/rules.d,${moduleDir}}
-
-    sed -i '/depmod/d' Makefile
-    substituteInPlace Makefile \
-      --replace-fail '/etc/udev/rules.d' "$out/lib/udev/rules.d"
-
     substituteInPlace fanatec.rules \
       --replace-fail '/usr/bin/evdev-joystick' '${lib.getExe' linuxConsoleTools "evdev-joystick"}' \
       --replace-fail '/bin/sh' '${lib.getExe bashNonInteractive}'
@@ -40,9 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = kernelModuleMakeFlags ++ [
     "KVERSION=${kernel.modDirVersion}"
     "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "MODULEDIR=$(out)/${moduleDir}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/hid"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
   ];
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  postInstall = ''
+    install -Dm444 fanatec.rules $out/lib/udev/rules.d/99-fanatec.rules
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
