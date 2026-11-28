From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.virtualbox: move to by-name and update kernel definition
Date: Sat, 28 Nov 2026 18:03:03 +0000
Message-ID: <594659.patch.3b02d3c9f6c0@nixpkgs.nixlore.dev>
In-Reply-To: <594659@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659/commits/3b02d3c9f6c015fde146bcd254855b10dfa32379
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtualbox/kernel.nix         | 36 +++++++++++++++++++
 pkgs/os-specific/linux/virtualbox/default.nix | 36 -------------------
 pkgs/top-level/linux-kernels.nix              |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/vi/virtualbox/kernel.nix
 delete mode 100644 pkgs/os-specific/linux/virtualbox/default.nix

diff --git a/pkgs/by-name/vi/virtualbox/kernel.nix b/pkgs/by-name/vi/virtualbox/kernel.nix
new file mode 100644
index 000000000000..c38bac7513bb
--- /dev/null
+++ b/pkgs/by-name/vi/virtualbox/kernel.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  virtualboxHardened,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+let
+  virtualbox = virtualboxHardened;
+in
+stdenv.mkDerivation {
+  pname = "virtualbox-modules";
+  version = "${virtualbox.version}-${kernel.version}";
+  src = virtualbox.modsrc;
+  hardeningDisable = [
+    "fortify"
+    "pic"
+    "stackprotector"
+  ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  env.KERN_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=$(out)"
+    "VBOX_ALLOW_MODULE_SIGNING=1"
+  ];
+  installTargets = [ "install" ];
+
+  enableParallelBuilding = true;
+
+  meta = virtualbox.meta // {
+    description = virtualbox.meta.description + " (kernel modules)";
+  };
+}
diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
deleted file mode 100644
index c38bac7513bb..000000000000
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  virtualboxHardened,
-  kernel,
-  kernelModuleMakeFlags,
-}:
-
-let
-  virtualbox = virtualboxHardened;
-in
-stdenv.mkDerivation {
-  pname = "virtualbox-modules";
-  version = "${virtualbox.version}-${kernel.version}";
-  src = virtualbox.modsrc;
-  hardeningDisable = [
-    "fortify"
-    "pic"
-    "stackprotector"
-  ];
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  env.KERN_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=$(out)"
-    "VBOX_ALLOW_MODULE_SIGNING=1"
-  ];
-  installTargets = [ "install" ];
-
-  enableParallelBuilding = true;
-
-  meta = virtualbox.meta // {
-    description = virtualbox.meta.description + " (kernel modules)";
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 9c29bb14f34f..194f443f0bcf 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -527,7 +527,7 @@ in
 
         virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
 
-        virtualbox = callPackage ../os-specific/linux/virtualbox { };
+        virtualbox = callPackage ../by-name/vi/virtualbox/kernel.nix { };
 
         virtualboxGuestAdditions = callPackage ../by-name/vi/virtualbox/guest-additions { };
 
