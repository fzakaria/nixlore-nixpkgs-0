From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] linuxPackages.vhba: migrate kernel module to by-name
Date: Tue, 04 Nov 2025 17:48:27 +0000
Message-ID: <458540.patch.b3bd938d3d5b@nixpkgs.nixlore.dev>
In-Reply-To: <458540@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540/commits/b3bd938d3d5b014efc99844826cb779babdf8d9d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/cdemu/vhba.nix | 46 ----------------------
 pkgs/by-name/cd/cdemu-daemon/vhba.nix      | 46 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 +-
 3 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/emulators/cdemu/vhba.nix
 create mode 100644 pkgs/by-name/cd/cdemu-daemon/vhba.nix

diff --git a/pkgs/applications/emulators/cdemu/vhba.nix b/pkgs/applications/emulators/cdemu/vhba.nix
deleted file mode 100644
index 7559dd14465f..000000000000
--- a/pkgs/applications/emulators/cdemu/vhba.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  kernel,
-  kernelModuleMakeFlags,
-  writeScript,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vhba";
-  version = "20260313";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/cdemu/vhba-module-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KTADv12dwrOG2w0F9ZXFVINVpTXW38Bv03n9mLsZAXQ=";
-  };
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)"
-  ];
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  passthru = {
-    updateScript = writeScript "update-vhba-module" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
-
-      set -eu -o pipefail
-
-      # Fetch the latest version from the SourceForge RSS feed for vhba-module
-      newVersion="$(curl -s "https://sourceforge.net/projects/cdemu/rss?path=/vhba-module" | pcre2grep -o1 'vhba-module-([0-9.]+)\.tar\.xz' | head -n 1)"
-
-      update-source-version linuxPackages.vhba "$newVersion"
-    '';
-  };
-
-  meta = {
-    description = "Provides a Virtual (SCSI) HBA";
-    homepage = "https://cdemu.sourceforge.io/about/vhba/";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ bendlas ];
-  };
-})
diff --git a/pkgs/by-name/cd/cdemu-daemon/vhba.nix b/pkgs/by-name/cd/cdemu-daemon/vhba.nix
new file mode 100644
index 000000000000..7559dd14465f
--- /dev/null
+++ b/pkgs/by-name/cd/cdemu-daemon/vhba.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  kernel,
+  kernelModuleMakeFlags,
+  writeScript,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vhba";
+  version = "20260313";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/cdemu/vhba-module-${finalAttrs.version}.tar.xz";
+    hash = "sha256-KTADv12dwrOG2w0F9ZXFVINVpTXW38Bv03n9mLsZAXQ=";
+  };
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  passthru = {
+    updateScript = writeScript "update-vhba-module" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Fetch the latest version from the SourceForge RSS feed for vhba-module
+      newVersion="$(curl -s "https://sourceforge.net/projects/cdemu/rss?path=/vhba-module" | pcre2grep -o1 'vhba-module-([0-9.]+)\.tar\.xz' | head -n 1)"
+
+      update-source-version linuxPackages.vhba "$newVersion"
+    '';
+  };
+
+  meta = {
+    description = "Provides a Virtual (SCSI) HBA";
+    homepage = "https://cdemu.sourceforge.io/about/vhba/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bendlas ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1c674c91fda0..8e5a62bfae8a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -555,7 +555,7 @@ in
         veikk-linux-driver = callPackage ../os-specific/linux/veikk-linux-driver { };
         vendor-reset = callPackage ../os-specific/linux/vendor-reset { };
 
-        vhba = callPackage ../applications/emulators/cdemu/vhba.nix { };
+        vhba = callPackage ../by-name/cd/cdemu-daemon/vhba.nix { };
 
         virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
 
