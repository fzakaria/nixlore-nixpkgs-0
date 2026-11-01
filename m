From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/oracle-cloud-infra: rename from oci
Date: Sun, 01 Nov 2026 10:47:03 +0000
Message-ID: <581706.patch.104643bdf23b@nixpkgs.nixlore.dev>
In-Reply-To: <581706@nixpkgs.nixlore.dev>
References: <581706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581706/commits/104643bdf23b9b6e2cd8093796ba75e3fe2e138a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"OCI" refers to Oracle Cloud Infrastructure and also to the Open Container
Initiative, and the modules for both are in `nixos/modules/virtualisation`
(`oci-image.nix` next to `oci-containers.nix`).

Use the name `oracle-cloud-infra` for the Oracle modules:

- the files `oci-*.nix` are now `oracle-cloud-infra-*.nix`,
- the image variant `oci` is now `oracle-cloud-infra`,
- `system.build.OCIImage` is now `system.build.oracleCloudInfraImage`,
- the internal option `oci.efi` is now `oracleCloudInfra.efi`.

`system.build.OCIImage` and `oci.efi` stay as deprecated aliases.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/oci/create-image.sh |  4 +-
 nixos/modules/image/images.nix                |  2 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/virtualisation/oci-common.nix   | 65 ----------------
 .../virtualisation/oci-config-user.nix        | 12 ---
 nixos/modules/virtualisation/oci-image.nix    | 70 ------------------
 nixos/modules/virtualisation/oci-options.nix  | 32 --------
 .../oracle-cloud-infra-common.nix             | 65 ++++++++++++++++
 .../oracle-cloud-infra-config-user.nix        | 12 +++
 .../oracle-cloud-infra-image.nix              | 74 +++++++++++++++++++
 .../oracle-cloud-infra-options.nix            | 43 +++++++++++
 11 files changed, 198 insertions(+), 183 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/oci-common.nix
 delete mode 100644 nixos/modules/virtualisation/oci-config-user.nix
 delete mode 100644 nixos/modules/virtualisation/oci-image.nix
 delete mode 100644 nixos/modules/virtualisation/oci-options.nix
 create mode 100644 nixos/modules/virtualisation/oracle-cloud-infra-common.nix
 create mode 100644 nixos/modules/virtualisation/oracle-cloud-infra-config-user.nix
 create mode 100644 nixos/modules/virtualisation/oracle-cloud-infra-image.nix
 create mode 100644 nixos/modules/virtualisation/oracle-cloud-infra-options.nix

diff --git a/nixos/maintainers/scripts/oci/create-image.sh b/nixos/maintainers/scripts/oci/create-image.sh
index 0d7332a0b272..a53420c219ad 100755
--- a/nixos/maintainers/scripts/oci/create-image.sh
+++ b/nixos/maintainers/scripts/oci/create-image.sh
@@ -3,7 +3,7 @@
 set -euo pipefail
 
 export NIX_PATH=nixpkgs=$(dirname $(readlink -f $0))/../../../..
-export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oci-image.nix
+export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oracle-cloud-infra-image.nix
 
 if (( $# < 1 )); then
     (
@@ -18,7 +18,7 @@ fi
 system="$1"; shift
 
 nix-build '<nixpkgs/nixos>' \
-    -A config.system.build.OCIImage \
+    -A config.system.build.oracleCloudInfraImage \
     --argstr system "$system" \
     --option system-features kvm \
     -o oci-image
diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 6b38eb700607..9215cea004d6 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -18,9 +18,9 @@ let
     linode = ../virtualisation/linode-image.nix;
     lxc = ../virtualisation/lxc-container.nix;
     lxc-metadata = ../virtualisation/lxc-image-metadata.nix;
-    oci = ../virtualisation/oci-image.nix;
     openstack = ../../maintainers/scripts/openstack/openstack-image.nix;
     openstack-zfs = ../../maintainers/scripts/openstack/openstack-image-zfs.nix;
+    oracle-cloud-infra = ../virtualisation/oracle-cloud-infra-image.nix;
     proxmox = ../virtualisation/proxmox-image.nix;
     proxmox-lxc = ../virtualisation/proxmox-lxc.nix;
     qemu-efi = ../virtualisation/disk-image.nix;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..47e8fd599486 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2109,9 +2109,9 @@
   ./virtualisation/lxcfs.nix
   ./virtualisation/nixos-containers.nix
   ./virtualisation/oci-containers.nix
-  ./virtualisation/oci-options.nix
   ./virtualisation/openstack-options.nix
   ./virtualisation/openvswitch.nix
+  ./virtualisation/oracle-cloud-infra-options.nix
   ./virtualisation/parallels-guest.nix
   ./virtualisation/podman/default.nix
   ./virtualisation/qemu-firmware.nix
diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
deleted file mode 100644
index d92cda7de437..000000000000
--- a/nixos/modules/virtualisation/oci-common.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.oci;
-in
-{
-  imports = [ ../profiles/qemu-guest.nix ];
-
-  # Taken from /proc/cmdline of Ubuntu 20.04.2 LTS on OCI
-  boot.kernelParams = [
-    "nvme.shutdown_timeout=10"
-    "nvme_core.shutdown_timeout=10"
-    "libiscsi.debug_libiscsi_eh=1"
-    "crash_kexec_post_notifiers"
-
-    # VNC console
-    "console=tty1"
-
-    # x86_64-linux
-    "console=ttyS0"
-
-    # aarch64-linux
-    "console=ttyAMA0,115200"
-  ];
-
-  boot.growPartition = true;
-
-  fileSystems."/" = {
-    device = "/dev/disk/by-label/nixos";
-    fsType = "ext4";
-    autoResize = true;
-  };
-
-  fileSystems."/boot" = lib.mkIf cfg.efi {
-    device = "/dev/disk/by-label/ESP";
-    fsType = "vfat";
-  };
-
-  boot.loader.efi.canTouchEfiVariables = false;
-  boot.loader.grub = {
-    device = if cfg.efi then "nodev" else "/dev/sda";
-    splashImage = null;
-    extraConfig = ''
-      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
-      terminal_input --append serial
-      terminal_output --append serial
-    '';
-    efiInstallAsRemovable = cfg.efi;
-    efiSupport = cfg.efi;
-  };
-
-  # https://docs.oracle.com/en-us/iaas/Content/Compute/Tasks/configuringntpservice.htm#Configuring_the_Oracle_Cloud_Infrastructure_NTP_Service_for_an_Instance
-  networking.timeServers = [ "169.254.169.254" ];
-
-  services.openssh.enable = true;
-
-  # Otherwise the instance may not have a working network-online.target,
-  # making the fetch-ssh-keys.service fail
-  networking.useNetworkd = lib.mkDefault true;
-}
diff --git a/nixos/modules/virtualisation/oci-config-user.nix b/nixos/modules/virtualisation/oci-config-user.nix
deleted file mode 100644
index 70c0b34efe7a..000000000000
--- a/nixos/modules/virtualisation/oci-config-user.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ modulesPath, ... }:
-
-{
-  # To build the configuration or use nix-env, you need to run
-  # either nixos-rebuild --upgrade or nix-channel --update
-  # to fetch the nixos channel.
-
-  # This configures everything but bootstrap services,
-  # which only need to be run once and have already finished
-  # if you are able to see this comment.
-  imports = [ "${modulesPath}/virtualisation/oci-common.nix" ];
-}
diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
deleted file mode 100644
index 1856b16f3d17..000000000000
--- a/nixos/modules/virtualisation/oci-image.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.oci;
-in
-{
-  imports = [
-    ./oci-common.nix
-    ../image/file-options.nix
-  ];
-
-  config = {
-    # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
-    # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
-    virtualisation.diskSizeAutoSupported = false;
-
-    system.nixos.tags = [ "oci" ];
-    image.extension = "qcow2";
-    system.build.image = config.system.build.OCIImage;
-    system.build.OCIImage = import ../../lib/make-disk-image.nix {
-      inherit config lib pkgs;
-      inherit (config.virtualisation) diskSize;
-      name = "oci-image";
-      baseName = config.image.baseName;
-      configFile = ./oci-config-user.nix;
-      format = "qcow2";
-      partitionTableType = if cfg.efi then "efi" else "legacy";
-    };
-
-    systemd.services.fetch-ssh-keys = {
-      description = "Fetch authorized_keys for root user";
-
-      wantedBy = [ "sshd.service" ];
-      before = [ "sshd.service" ];
-
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-
-      path = [
-        pkgs.coreutils
-        pkgs.curl
-      ];
-      script = ''
-        mkdir -m 0700 -p /root/.ssh
-        if [ -f /root/.ssh/authorized_keys ]; then
-          echo "Authorized keys have already been downloaded"
-        else
-          echo "Downloading authorized keys from Instance Metadata Service v2"
-          curl -s -S -L \
-            -H "Authorization: Bearer Oracle" \
-            -o /root/.ssh/authorized_keys \
-            http://169.254.169.254/opc/v2/instance/metadata/ssh_authorized_keys
-          chmod 600 /root/.ssh/authorized_keys
-        fi
-      '';
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        StandardError = "journal+console";
-        StandardOutput = "journal+console";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/virtualisation/oci-options.nix b/nixos/modules/virtualisation/oci-options.nix
deleted file mode 100644
index b8d66c0290b3..000000000000
--- a/nixos/modules/virtualisation/oci-options.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  ...
-}:
-{
-  imports = [
-    ./disk-size-option.nix
-    (lib.mkRenamedOptionModuleWith {
-      sinceRelease = 2411;
-      from = [
-        "oci"
-        "diskSize"
-      ];
-      to = [
-        "virtualisation"
-        "diskSize"
-      ];
-    })
-  ];
-
-  options = {
-    oci = {
-      efi = lib.mkOption {
-        default = true;
-        internal = true;
-        description = ''
-          Whether the OCI instance is using EFI.
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/virtualisation/oracle-cloud-infra-common.nix b/nixos/modules/virtualisation/oracle-cloud-infra-common.nix
new file mode 100644
index 000000000000..0d62bce2dd32
--- /dev/null
+++ b/nixos/modules/virtualisation/oracle-cloud-infra-common.nix
@@ -0,0 +1,65 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.oracleCloudInfra;
+in
+{
+  imports = [ ../profiles/qemu-guest.nix ];
+
+  # Taken from /proc/cmdline of Ubuntu 20.04.2 LTS on Oracle Cloud Infrastructure
+  boot.kernelParams = [
+    "nvme.shutdown_timeout=10"
+    "nvme_core.shutdown_timeout=10"
+    "libiscsi.debug_libiscsi_eh=1"
+    "crash_kexec_post_notifiers"
+
+    # VNC console
+    "console=tty1"
+
+    # x86_64-linux
+    "console=ttyS0"
+
+    # aarch64-linux
+    "console=ttyAMA0,115200"
+  ];
+
+  boot.growPartition = true;
+
+  fileSystems."/" = {
+    device = "/dev/disk/by-label/nixos";
+    fsType = "ext4";
+    autoResize = true;
+  };
+
+  fileSystems."/boot" = lib.mkIf cfg.efi {
+    device = "/dev/disk/by-label/ESP";
+    fsType = "vfat";
+  };
+
+  boot.loader.efi.canTouchEfiVariables = false;
+  boot.loader.grub = {
+    device = if cfg.efi then "nodev" else "/dev/sda";
+    splashImage = null;
+    extraConfig = ''
+      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
+      terminal_input --append serial
+      terminal_output --append serial
+    '';
+    efiInstallAsRemovable = cfg.efi;
+    efiSupport = cfg.efi;
+  };
+
+  # https://docs.oracle.com/en-us/iaas/Content/Compute/Tasks/configuringntpservice.htm#Configuring_the_Oracle_Cloud_Infrastructure_NTP_Service_for_an_Instance
+  networking.timeServers = [ "169.254.169.254" ];
+
+  services.openssh.enable = true;
+
+  # Otherwise the instance may not have a working network-online.target,
+  # making the fetch-ssh-keys.service fail
+  networking.useNetworkd = lib.mkDefault true;
+}
diff --git a/nixos/modules/virtualisation/oracle-cloud-infra-config-user.nix b/nixos/modules/virtualisation/oracle-cloud-infra-config-user.nix
new file mode 100644
index 000000000000..08edfca2a3cc
--- /dev/null
+++ b/nixos/modules/virtualisation/oracle-cloud-infra-config-user.nix
@@ -0,0 +1,12 @@
+{ modulesPath, ... }:
+
+{
+  # To build the configuration or use nix-env, you need to run
+  # either nixos-rebuild --upgrade or nix-channel --update
+  # to fetch the nixos channel.
+
+  # This configures everything but bootstrap services,
+  # which only need to be run once and have already finished
+  # if you are able to see this comment.
+  imports = [ "${modulesPath}/virtualisation/oracle-cloud-infra-common.nix" ];
+}
diff --git a/nixos/modules/virtualisation/oracle-cloud-infra-image.nix b/nixos/modules/virtualisation/oracle-cloud-infra-image.nix
new file mode 100644
index 000000000000..f43a50aefad3
--- /dev/null
+++ b/nixos/modules/virtualisation/oracle-cloud-infra-image.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.oracleCloudInfra;
+in
+{
+  imports = [
+    ./oracle-cloud-infra-common.nix
+    ../image/file-options.nix
+  ];
+
+  config = {
+    # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
+    # to avoid breaking existing configs using that.
+    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
+    virtualisation.diskSizeAutoSupported = false;
+
+    system.nixos.tags = [ "oci" ];
+    image.extension = "qcow2";
+    system.build.image = config.system.build.oracleCloudInfraImage;
+    system.build.OCIImage =
+      lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2611)
+        "system.build.OCIImage was renamed to system.build.oracleCloudInfraImage."
+        config.system.build.oracleCloudInfraImage;
+    system.build.oracleCloudInfraImage = import ../../lib/make-disk-image.nix {
+      inherit config lib pkgs;
+      inherit (config.virtualisation) diskSize;
+      name = "oci-image";
+      baseName = config.image.baseName;
+      configFile = ./oracle-cloud-infra-config-user.nix;
+      format = "qcow2";
+      partitionTableType = if cfg.efi then "efi" else "legacy";
+    };
+
+    systemd.services.fetch-ssh-keys = {
+      description = "Fetch authorized_keys for root user";
+
+      wantedBy = [ "sshd.service" ];
+      before = [ "sshd.service" ];
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      path = [
+        pkgs.coreutils
+        pkgs.curl
+      ];
+      script = ''
+        mkdir -m 0700 -p /root/.ssh
+        if [ -f /root/.ssh/authorized_keys ]; then
+          echo "Authorized keys have already been downloaded"
+        else
+          echo "Downloading authorized keys from Instance Metadata Service v2"
+          curl -s -S -L \
+            -H "Authorization: Bearer Oracle" \
+            -o /root/.ssh/authorized_keys \
+            http://169.254.169.254/opc/v2/instance/metadata/ssh_authorized_keys
+          chmod 600 /root/.ssh/authorized_keys
+        fi
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        StandardError = "journal+console";
+        StandardOutput = "journal+console";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/virtualisation/oracle-cloud-infra-options.nix b/nixos/modules/virtualisation/oracle-cloud-infra-options.nix
new file mode 100644
index 000000000000..3336fb37aea2
--- /dev/null
+++ b/nixos/modules/virtualisation/oracle-cloud-infra-options.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  ...
+}:
+{
+  imports = [
+    ./disk-size-option.nix
+    (lib.mkRenamedOptionModuleWith {
+      sinceRelease = 2411;
+      from = [
+        "oci"
+        "diskSize"
+      ];
+      to = [
+        "virtualisation"
+        "diskSize"
+      ];
+    })
+    (lib.mkRenamedOptionModuleWith {
+      sinceRelease = 2611;
+      from = [
+        "oci"
+        "efi"
+      ];
+      to = [
+        "oracleCloudInfra"
+        "efi"
+      ];
+    })
+  ];
+
+  options = {
+    oracleCloudInfra = {
+      efi = lib.mkOption {
+        default = true;
+        internal = true;
+        description = ''
+          Whether the Oracle Cloud Infrastructure instance is using EFI.
+        '';
+      };
+    };
+  };
+}
