From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pkgs/os-specific: fix typos
Date: Sun, 02 Aug 2026 16:32:04 +0000
Message-ID: <548474.patch.857a1c3a4f78@nixpkgs.nixlore.dev>
In-Reply-To: <548474@nixpkgs.nixlore.dev>
References: <548474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548474/commits/857a1c3a4f784759f1ff4298dab20be9a2cc8858
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix                 | 2 +-
 pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix              | 2 +-
 pkgs/os-specific/cygwin/newlib-cygwin/default.nix             | 2 +-
 .../darwin/sourceRelease/update-source-releases.sh            | 2 +-
 pkgs/os-specific/linux/kernel/common-config.nix               | 4 ++--
 pkgs/os-specific/linux/lvm2/common.nix                        | 2 +-
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix           | 2 +-
 pkgs/os-specific/linux/trelay/default.nix                     | 2 +-
 8 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
index fc925e46ec09..87fa9e270413 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
@@ -28,6 +28,6 @@ mkDerivation {
     cp "${pciutils}/share/pci.ids" "$out/share/pci.ids"
   '';
 
-  meta.platorms = lib.platforms.freebsd;
+  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "pciconf";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
index 45d70b5fc35e..3c368c001417 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
@@ -6,5 +6,5 @@ mkDerivation {
   path = "usr.sbin/vidcontrol";
 
   meta.mainProgram = "vidcontrol";
-  meta.platorms = lib.platforms.freebsd;
+  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 516498e6ec3b..86420948acf6 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -154,7 +154,7 @@
           "--enable-static"
           "--disable-dumper"
           "--with-cross-bootstrap"
-          # if gm4 or gnum4 are in PATH, they would be be preferred to nixpkgs m4
+          # if gm4 or gnum4 are in PATH, they would be preferred to nixpkgs m4
           "M4=m4"
         ];
 
diff --git a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
index 8e416bfc3483..29f2bfc1edff 100755
--- a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
+++ b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
@@ -104,7 +104,7 @@ git clone --branch "$tag" https://github.com/apple-oss-distributions/distributio
 cd distribution-macOS
 
 for package in "${packages[@]}"; do
-    # If the tag exists in `release.json`, use that as an optimization to avoid downloading unnecessarily from Github.
+    # If the tag exists in `release.json`, use that as an optimization to avoid downloading unnecessarily from GitHub.
     packageTag=$(jq -r --arg package "$package" '.projects[] | select(.project == $package) | .tag' release.json)
     packageCommit=$(git ls-tree -d HEAD "$package" | awk '{print $3}')
 
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ef681fa9e292..c4e858e676fa 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -670,7 +670,7 @@ let
 
       USB_EHCI_ROOT_HUB_TT = yes; # Root Hub Transaction Translators
       USB_EHCI_TT_NEWSCHED = yes; # Improved transaction translator scheduling
-      USB_HIDDEV = yes; # USB Raw HID Devices (like monitor controls and Uninterruptable Power Supplies)
+      USB_HIDDEV = yes; # USB Raw HID Devices (like monitor controls and Uninterruptible Power Supplies)
 
       # default to dual role mode
       USB_DWC2_DUAL_ROLE = yes;
@@ -1393,7 +1393,7 @@ let
         HOTPLUG_PCI_ACPI = yes; # PCI hotplug using ACPI
         HOTPLUG_PCI_PCIE = yes; # PCI-Expresscard hotplug support
 
-        # Allos PCIe devices report errors with Advanced Error Reporting (AER).
+        # Allows PCIe devices to report errors with Advanced Error Reporting (AER).
         PCIEAER = yes;
         ACPI_APEI_PCIEAER = yes;
 
diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 83b6502405c8..5a9c206950cb 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -17,7 +17,7 @@
   udev,
   udevCheckHook,
   onlyLib ? stdenv.hostPlatform.isStatic,
-  # Otherwise we have a infinity recursion during static compilation
+  # Otherwise we have an infinite recursion during static compilation
   enableUtilLinux ? !stdenv.hostPlatform.isStatic,
   util-linux,
   enableVDO ? false,
diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index f81a304ba152..d0cac9dee6ad 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://www.nvidia.com/object/unix.html";
-    description = "Fabricmanager daemon for NVLink intialization and control";
+    description = "Fabricmanager daemon for NVLink initialization and control";
     license = lib.licenses.unfreeRedistributable;
     platforms = nvidia_x11.meta.platforms;
     mainProgram = "nv-fabricmanager";
diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
index eaf83d64f982..017b12af72a1 100644
--- a/pkgs/os-specific/linux/trelay/default.nix
+++ b/pkgs/os-specific/linux/trelay/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "For relaying IP packets between two devices to build a IP bridge between them";
+    description = "For relaying IP packets between two devices to build an IP bridge between them";
     longDescription = ''
       A kernel module that relays ethernet packets between two devices (similar to a bridge),
       but without any MAC address checks.
