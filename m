From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/61] nixos/iscsi-root-initiator: Drop
Date: Mon, 12 Oct 2026 01:05:16 +0000
Message-ID: <573038.patch.7c99fb73fc92@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/7c99fb73fc9276c8e71ef722bd1da8eb30fe837d
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   4 +
 .../networking/iscsi/root-initiator.nix       | 226 --------------
 nixos/tests/all-tests.nix                     |   2 -
 nixos/tests/iscsi-multipath-root.nix          | 294 ------------------
 nixos/tests/iscsi-root.nix                    | 185 -----------
 7 files changed, 6 insertions(+), 708 deletions(-)
 delete mode 100644 nixos/modules/services/networking/iscsi/root-initiator.nix
 delete mode 100644 nixos/tests/iscsi-multipath-root.nix
 delete mode 100644 nixos/tests/iscsi-root.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 687661258f3c..69f3ec774e6c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -379,6 +379,8 @@
 
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
 
+- `boot.iscsi-initiator` no longer has any stage 1 implementation due to the removal of scripted stage 1.
+
 - [firefox-syncserver.database.type](#opt-services.firefox-syncserver.database.type) no longer defaults to `"mysql"`. You must now explicitly choose between `"mysql"` and `"postgresql"`. New deployments should prefer PostgreSQL.
 
 - `chatgpt` has been retargeted to OpenAI's new ChatGPT desktop app, while the previous app has been renamed to `chatgpt-classic`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f327ecaa845e..6725b3bdcfc0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1293,7 +1293,6 @@
   ./services/networking/iperf3.nix
   ./services/networking/ircd-hybrid/default.nix
   ./services/networking/iscsi/initiator.nix
-  ./services/networking/iscsi/root-initiator.nix
   ./services/networking/iscsi/target.nix
   ./services/networking/ivpn.nix
   ./services/networking/iwd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 7fbc59ef6a72..8be4235960dc 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -24,6 +24,10 @@ in
     (mkRemovedOptionModule [ "boot" "loader" "raspberryPi" ]
       "The raspberryPi boot loader has been removed. See https://github.com/NixOS/nixpkgs/pull/241534 for what to use instead."
     )
+    (mkRemovedOptionModule [
+      "boot"
+      "iscsi-initiator"
+    ] "Support for booting from iSCSI has been removed due to lack of maintenance.")
     (mkRemovedOptionModule [ "environment" "blcr" "enable" ] "The BLCR module has been removed")
     (mkRemovedOptionModule [ "environment" "noXlibs" ] ''
       The environment.noXlibs option was removed, as it often caused surprising breakages for new users.
diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
deleted file mode 100644
index 9a93bfc0ed4f..000000000000
--- a/nixos/modules/services/networking/iscsi/root-initiator.nix
+++ /dev/null
@@ -1,226 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-with lib;
-let
-  cfg = config.boot.iscsi-initiator;
-in
-{
-  # If you're booting entirely off another machine you may want to add
-  # this snippet to always boot the latest "system" version. It is not
-  # enabled by default in case you have an initrd on a local disk:
-  #
-  #     boot.initrd.postMountCommands = ''
-  #       ln -sfn /nix/var/nix/profiles/system/init /mnt-root/init
-  #       stage2Init=/init
-  #     '';
-  #
-  # Note: Theoretically you might want to connect to multiple portals and
-  # log in to multiple targets, however the authors of this module so far
-  # don't have the need or expertise to reasonably implement it. Also,
-  # consider carefully before making your boot chain depend on multiple
-  # machines to be up.
-  options.boot.iscsi-initiator = with types; {
-    name = mkOption {
-      description = ''
-        Name of the iSCSI initiator to boot from. Note, booting from iscsi
-        requires networkd based networking.
-      '';
-      default = null;
-      example = "iqn.2020-08.org.linux-iscsi.initiatorhost:example";
-      type = nullOr str;
-    };
-
-    discoverPortal = mkOption {
-      description = ''
-        iSCSI portal to boot from.
-      '';
-      default = null;
-      example = "192.168.1.1:3260";
-      type = nullOr str;
-    };
-
-    discoverType = mkOption {
-      description = ''
-        Target discovery type.
-        Change this if you want to discover your targes via an iSNS server
-        or use the targets provided via firmware settings.
-        See {manpage}`iscsiadm(8)`.
-      '';
-      default = "sendtargets";
-      example = "sendtargets";
-      type = enum [
-        "st"
-        "sendtargets"
-        "isns"
-        "fw"
-      ];
-    };
-
-    target = mkOption {
-      description = ''
-        Name of the iSCSI target to boot from.
-      '';
-      default = null;
-      example = "iqn.2020-08.org.linux-iscsi.targethost:example";
-      type = nullOr str;
-    };
-
-    logLevel = mkOption {
-      description = ''
-        Higher numbers elicits more logs.
-      '';
-      default = 1;
-      example = 8;
-      type = int;
-    };
-
-    loginAll = mkOption {
-      description = ''
-        Do not log into a specific target on the portal, but to all that we discover.
-        This overrides setting target.
-      '';
-      type = bool;
-      default = false;
-    };
-
-    extraIscsiCommands = mkOption {
-      description = "Extra iscsi commands to run in the initrd.";
-      default = "";
-      type = lines;
-    };
-
-    extraConfig = mkOption {
-      description = "Extra lines to append to /etc/iscsid.conf";
-      default = null;
-      type = nullOr lines;
-    };
-
-    extraConfigFile = mkOption {
-      description = ''
-        Append an additional file's contents to `/etc/iscsid.conf`. Use a non-store path
-        and store passwords in this file. Note: the file specified here must be available
-        in the initrd, see: `boot.initrd.secrets`.
-      '';
-      default = null;
-      type = nullOr str;
-    };
-  };
-
-  config = mkIf (cfg.name != null) {
-    # The "scripted" networking configuration (ie: non-networkd)
-    # doesn't properly order the start and stop of the interfaces, and the
-    # network interfaces are torn down before unmounting disks. Since this
-    # module is specifically for very-early-boot network mounts, we need
-    # the network to stay on.
-    #
-    # We could probably fix the scripted options to properly order, but I'm
-    # not inclined to invest that time today. Hopefully this gets users far
-    # enough along and they can just use networkd.
-    networking.useNetworkd = true;
-    networking.useDHCP = false; # Required to set useNetworkd = true
-
-    boot.initrd = {
-      network.enable = true;
-
-      # By default, the stage-1 disables the network and resets the interfaces
-      # on startup. Since our startup disks are on the network, we can't let
-      # the network not work.
-      network.flushBeforeStage2 = false;
-
-      kernelModules = [ "iscsi_tcp" ];
-
-      extraUtilsCommands = ''
-        copy_bin_and_libs ${pkgs.openiscsi}/bin/iscsid
-        copy_bin_and_libs ${pkgs.openiscsi}/bin/iscsiadm
-        ${optionalString (
-          !config.boot.initrd.network.ssh.enable
-        ) "cp -pv ${pkgs.glibc.out}/lib/libnss_files.so.* $out/lib"}
-
-        mkdir -p $out/etc/iscsi
-        cp ${config.environment.etc.hosts.source} $out/etc/hosts
-        cp ${pkgs.openiscsi}/etc/iscsi/iscsid.conf $out/etc/iscsi/iscsid.fragment.conf
-        chmod +w $out/etc/iscsi/iscsid.fragment.conf
-        cat << 'EOF' >> $out/etc/iscsi/iscsid.fragment.conf
-        ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
-        EOF
-      '';
-
-      extraUtilsCommandsTest = ''
-        $out/bin/iscsiadm --version
-      '';
-
-      preLVMCommands =
-        let
-          extraCfgDumper = optionalString (cfg.extraConfigFile != null) ''
-            if [ -f "${cfg.extraConfigFile}" ]; then
-              printf "\n# The following is from ${cfg.extraConfigFile}:\n"
-              cat "${cfg.extraConfigFile}"
-            else
-              echo "Warning: boot.iscsi-initiator.extraConfigFile ${cfg.extraConfigFile} does not exist!" >&2
-            fi
-          '';
-        in
-        ''
-          ${optionalString (!config.boot.initrd.network.ssh.enable) ''
-            # stolen from initrd-ssh.nix
-            echo 'root:x:0:0:root:/root:/bin/ash' > /etc/passwd
-            echo 'passwd: files' > /etc/nsswitch.conf
-          ''}
-
-          cp -f $extraUtils/etc/hosts /etc/hosts
-
-          mkdir -p /etc/iscsi /run/lock/iscsi
-          echo "InitiatorName=${cfg.name}" > /etc/iscsi/initiatorname.iscsi
-
-          (
-            cat "$extraUtils/etc/iscsi/iscsid.fragment.conf"
-            printf "\n"
-            ${optionalString cfg.loginAll ''echo "node.startup = automatic"''}
-            ${extraCfgDumper}
-          ) > /etc/iscsi/iscsid.conf
-
-          iscsid --foreground --no-pid-file --debug ${toString cfg.logLevel} &
-          iscsiadm --mode discoverydb \
-            --type ${cfg.discoverType} \
-            --discover \
-            --portal ${escapeShellArg cfg.discoverPortal} \
-            --debug ${toString cfg.logLevel}
-
-          ${
-            if cfg.loginAll then
-              ''
-                iscsiadm --mode node --loginall all
-              ''
-            else
-              ''
-                iscsiadm --mode node --targetname ${escapeShellArg cfg.target} --login
-              ''
-          }
-
-          ${cfg.extraIscsiCommands}
-
-          pkill -9 iscsid
-        '';
-    };
-
-    services.openiscsi = {
-      enable = true;
-      inherit (cfg) name;
-    };
-
-    assertions = [
-      {
-        assertion = cfg.loginAll -> cfg.target == null;
-        message = "iSCSI target name is set while login on all portals is enabled.";
-      }
-      {
-        assertion = !config.boot.initrd.systemd.enable;
-        message = "systemd stage 1 does not support iscsi yet.";
-      }
-    ];
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a56849c29d5..b6796de82a56 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -937,8 +937,6 @@ in
   ipget = runTest ./ipget.nix;
   ipv6 = runTest ./ipv6.nix;
   irqbalance = runTest ./irqbalance.nix;
-  iscsi-multipath-root = runTest ./iscsi-multipath-root.nix;
-  iscsi-root = runTest ./iscsi-root.nix;
   isolate = runTest ./isolate.nix;
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
diff --git a/nixos/tests/iscsi-multipath-root.nix b/nixos/tests/iscsi-multipath-root.nix
deleted file mode 100644
index 08cd0c0f3f30..000000000000
--- a/nixos/tests/iscsi-multipath-root.nix
+++ /dev/null
@@ -1,294 +0,0 @@
-{ pkgs, lib, ... }:
-let
-  initiatorName = "iqn.2020-08.org.linux-iscsi.initiatorhost:example";
-  targetName = "iqn.2003-01.org.linux-iscsi.target.x8664:sn.acf8fd9c23af";
-in
-{
-  name = "iscsi";
-
-  nodes = {
-    target =
-      {
-        config,
-        pkgs,
-        lib,
-        ...
-      }:
-      {
-        virtualisation.vlans = [
-          1
-          2
-        ];
-        services.target = {
-          enable = true;
-          config = {
-            fabric_modules = [ ];
-            storage_objects = [
-              {
-                dev = "/dev/vdb";
-                name = "test";
-                plugin = "block";
-                write_back = true;
-                wwn = "92b17c3f-6b40-4168-b082-ceeb7b495522";
-              }
-            ];
-            targets = [
-              {
-                fabric = "iscsi";
-                tpgs = [
-                  {
-                    enable = true;
-                    attributes = {
-                      authentication = 0;
-                      generate_node_acls = 1;
-                    };
-                    luns = [
-                      {
-                        alias = "94dfe06967";
-                        alua_tg_pt_gp_name = "default_tg_pt_gp";
-                        index = 0;
-                        storage_object = "/backstores/block/test";
-                      }
-                    ];
-                    node_acls = [
-                      {
-                        mapped_luns = [
-                          {
-                            alias = "d42f5bdf8a";
-                            index = 0;
-                            tpg_lun = 0;
-                            write_protect = false;
-                          }
-                        ];
-                        node_wwn = initiatorName;
-                      }
-                    ];
-                    portals = [
-                      {
-                        ip_address = "0.0.0.0";
-                        iser = false;
-                        offload = false;
-                        port = 3260;
-                      }
-                    ];
-                    tag = 1;
-                  }
-                ];
-                wwn = targetName;
-              }
-            ];
-          };
-        };
-
-        networking.firewall.allowedTCPPorts = [ 3260 ];
-        networking.firewall.allowedUDPPorts = [ 3260 ];
-
-        virtualisation.memorySize = 2048;
-        virtualisation.emptyDiskImages = [ 2048 ];
-      };
-
-    initiatorAuto =
-      {
-        nodes,
-        config,
-        pkgs,
-        ...
-      }:
-      {
-        virtualisation.vlans = [
-          1
-          2
-        ];
-
-        services.multipath = {
-          enable = true;
-          defaults = ''
-            find_multipaths yes
-            user_friendly_names yes
-          '';
-          pathGroups = [
-            {
-              alias = 123456;
-              wwid = "3600140592b17c3f6b404168b082ceeb7";
-            }
-          ];
-        };
-
-        services.openiscsi = {
-          enable = true;
-          enableAutoLoginOut = true;
-          discoverPortal = "target";
-          name = initiatorName;
-        };
-
-        environment.systemPackages = with pkgs; [
-          xfsprogs
-        ];
-
-        environment.etc."initiator-root-disk-closure".source =
-          nodes.initiatorRootDisk.system.build.toplevel;
-
-        nix.settings = {
-          substituters = lib.mkForce [ ];
-          hashed-mirrors = null;
-          connect-timeout = 1;
-        };
-      };
-
-    initiatorRootDisk =
-      {
-        config,
-        pkgs,
-        modulesPath,
-        lib,
-        ...
-      }:
-      {
-        boot.initrd.network.enable = true;
-        boot.loader.grub.enable = false;
-
-        boot.kernelParams = lib.mkOverride 5 [
-          "boot.shell_on_fail"
-          "console=tty1"
-          "ip=192.168.1.1:::255.255.255.0::ens9:none"
-          "ip=192.168.2.1:::255.255.255.0::ens10:none"
-        ];
-
-        # defaults to true, puts some code in the initrd that tries to mount an overlayfs on /nix/store
-        virtualisation.writableStore = false;
-        virtualisation.vlans = [
-          1
-          2
-        ];
-
-        services.multipath = {
-          enable = true;
-          defaults = ''
-            find_multipaths yes
-            user_friendly_names yes
-          '';
-          pathGroups = [
-            {
-              alias = 123456;
-              wwid = "3600140592b17c3f6b404168b082ceeb7";
-            }
-          ];
-        };
-
-        fileSystems = lib.mkOverride 5 {
-          "/" = {
-            fsType = "xfs";
-            device = "/dev/mapper/123456";
-            options = [ "_netdev" ];
-          };
-        };
-
-        boot.initrd.extraFiles."etc/multipath/wwids".source =
-          pkgs.writeText "wwids" "/3600140592b17c3f6b404168b082ceeb7/";
-
-        boot.initrd.systemd.enable = false;
-        boot.iscsi-initiator = {
-          discoverPortal = "target";
-          name = initiatorName;
-          target = targetName;
-          extraIscsiCommands = ''
-            iscsiadm -m discovery -o update -t sendtargets -p 192.168.2.3 --login
-          '';
-        };
-      };
-
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      target.start()
-      target.wait_for_unit("iscsi-target.service")
-
-      initiatorAuto.start()
-
-      initiatorAuto.wait_for_unit("iscsid.service")
-      initiatorAuto.wait_for_unit("iscsi.service")
-      initiatorAuto.get_unit_info("iscsi")
-
-      # Expecting this to fail since we should already know about 192.168.1.3
-      initiatorAuto.fail("iscsiadm -m discovery -o update -t sendtargets -p 192.168.1.3 --login")
-      # Expecting this to succeed since we don't yet know about 192.168.2.3
-      initiatorAuto.succeed("iscsiadm -m discovery -o update -t sendtargets -p 192.168.2.3 --login")
-
-      # /dev/sda is provided by iscsi on target
-      initiatorAuto.succeed("set -x; while ! test -e /dev/sda; do sleep 1; done")
-
-      initiatorAuto.succeed("mkfs.xfs /dev/sda")
-      initiatorAuto.succeed("mkdir /mnt")
-
-      # Start by verifying /dev/sda and /dev/sdb are both the same disk
-      initiatorAuto.succeed("mount /dev/sda /mnt")
-      initiatorAuto.succeed("touch /mnt/hi")
-      initiatorAuto.succeed("umount /mnt")
-
-      initiatorAuto.succeed("mount /dev/sdb /mnt")
-      initiatorAuto.succeed("test -e /mnt/hi")
-      initiatorAuto.succeed("umount /mnt")
-
-      initiatorAuto.succeed("systemctl restart multipathd")
-      initiatorAuto.succeed("systemd-cat multipath -ll")
-
-      # Install our RootDisk machine to 123456, the alias to the device that multipath is now managing
-      initiatorAuto.succeed("mount /dev/mapper/123456 /mnt")
-      initiatorAuto.succeed("mkdir -p /mnt/etc/{multipath,iscsi}")
-      initiatorAuto.succeed("cp -r /etc/multipath/wwids /mnt/etc/multipath/wwids")
-      initiatorAuto.succeed("cp -r /etc/iscsi/{nodes,send_targets} /mnt/etc/iscsi")
-      initiatorAuto.succeed(
-        "nixos-install --no-bootloader --no-root-passwd --system /etc/initiator-root-disk-closure"
-      )
-      initiatorAuto.succeed("umount /mnt")
-      initiatorAuto.shutdown()
-
-      initiatorRootDisk.start()
-      initiatorRootDisk.wait_for_unit("multi-user.target")
-      initiatorRootDisk.wait_for_unit("iscsid")
-
-      # Log in over both nodes
-      initiatorRootDisk.fail("iscsiadm -m discovery -o update -t sendtargets -p 192.168.1.3 --login")
-      initiatorRootDisk.fail("iscsiadm -m discovery -o update -t sendtargets -p 192.168.2.3 --login")
-      initiatorRootDisk.succeed("systemctl restart multipathd")
-      initiatorRootDisk.succeed("systemd-cat multipath -ll")
-
-      # Verify we can write and sync the root disk
-      initiatorRootDisk.succeed("mkdir /scratch")
-      initiatorRootDisk.succeed("touch /scratch/both-up")
-      initiatorRootDisk.succeed("sync /scratch")
-
-      # Verify we can write to the root with ens9 (sda, 192.168.1.3) down
-      initiatorRootDisk.succeed("ip link set ens9 down")
-      initiatorRootDisk.succeed("touch /scratch/ens9-down")
-      initiatorRootDisk.succeed("sync /scratch")
-      initiatorRootDisk.succeed("ip link set ens9 up")
-
-      # todo: better way to wait until multipath notices the link is back
-      initiatorRootDisk.succeed("sleep 5")
-      initiatorRootDisk.succeed("touch /scratch/both-down")
-      initiatorRootDisk.succeed("sync /scratch")
-
-      # Verify we can write to the root with ens10 (sdb, 192.168.2.3) down
-      initiatorRootDisk.succeed("ip link set ens10 down")
-      initiatorRootDisk.succeed("touch /scratch/ens10-down")
-      initiatorRootDisk.succeed("sync /scratch")
-      initiatorRootDisk.succeed("ip link set ens10 up")
-      initiatorRootDisk.succeed("touch /scratch/ens10-down")
-      initiatorRootDisk.succeed("sync /scratch")
-
-      initiatorRootDisk.succeed("ip link set ens9 up")
-      initiatorRootDisk.succeed("ip link set ens10 up")
-      initiatorRootDisk.shutdown()
-
-      # Verify we can boot with the target's eth1 down, forcing
-      # it to multipath via the second link
-      target.succeed("ip link set eth1 down")
-      initiatorRootDisk.start()
-      initiatorRootDisk.wait_for_unit("multi-user.target")
-      initiatorRootDisk.wait_for_unit("iscsid")
-      initiatorRootDisk.succeed("test -e /scratch/both-up")
-    '';
-}
diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
deleted file mode 100644
index 57f9d11cc72d..000000000000
--- a/nixos/tests/iscsi-root.nix
+++ /dev/null
@@ -1,185 +0,0 @@
-{ pkgs, lib, ... }:
-let
-  initiatorName = "iqn.2020-08.org.linux-iscsi.initiatorhost:example";
-  targetName = "iqn.2003-01.org.linux-iscsi.target.x8664:sn.acf8fd9c23af";
-in
-{
-  name = "iscsi";
-  meta.maintainers = with lib.maintainers; [
-    das_j
-    helsinki-Jo
-  ];
-
-  nodes = {
-    target =
-      {
-        config,
-        pkgs,
-        lib,
-        ...
-      }:
-      {
-        services.target = {
-          enable = true;
-          config = {
-            fabric_modules = [ ];
-            storage_objects = [
-              {
-                dev = "/dev/vdb";
-                name = "test";
-                plugin = "block";
-                write_back = true;
-                wwn = "92b17c3f-6b40-4168-b082-ceeb7b495522";
-              }
-            ];
-            targets = [
-              {
-                fabric = "iscsi";
-                tpgs = [
-                  {
-                    enable = true;
-                    attributes = {
-                      authentication = 0;
-                      generate_node_acls = 1;
-                    };
-                    luns = [
-                      {
-                        alias = "94dfe06967";
-                        alua_tg_pt_gp_name = "default_tg_pt_gp";
-                        index = 0;
-                        storage_object = "/backstores/block/test";
-                      }
-                    ];
-                    node_acls = [
-                      {
-                        mapped_luns = [
-                          {
-                            alias = "d42f5bdf8a";
-                            index = 0;
-                            tpg_lun = 0;
-                            write_protect = false;
-                          }
-                        ];
-                        node_wwn = initiatorName;
-                      }
-                    ];
-                    portals = [
-                      {
-                        ip_address = "[::]";
-                        iser = false;
-                        offload = false;
-                        port = 3260;
-                      }
-                    ];
-                    tag = 1;
-                  }
-                ];
-                wwn = targetName;
-              }
-            ];
-          };
-        };
-
-        networking.firewall.allowedTCPPorts = [ 3260 ];
-        networking.firewall.allowedUDPPorts = [ 3260 ];
-
-        virtualisation.memorySize = 2048;
-        virtualisation.emptyDiskImages = [ 2048 ];
-      };
-
-    initiatorAuto =
-      {
-        nodes,
-        config,
-        pkgs,
-        ...
-      }:
-      {
-        services.openiscsi = {
-          enable = true;
-          enableAutoLoginOut = true;
-          discoverPortal = "target";
-          name = initiatorName;
-        };
-
-        environment.systemPackages = with pkgs; [
-          xfsprogs
-        ];
-
-        system.extraDependencies = [ nodes.initiatorRootDisk.system.build.toplevel ];
-
-        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
-
-        nix.settings = {
-          substituters = lib.mkForce [ ];
-          hashed-mirrors = null;
-          connect-timeout = 1;
-        };
-      };
-
-    initiatorRootDisk =
-      {
-        config,
-        pkgs,
-        modulesPath,
-        lib,
-        ...
-      }:
-      {
-        boot.loader.grub.enable = false;
-        boot.kernelParams = lib.mkOverride 5 [
-          "boot.shell_on_fail"
-          "console=tty1"
-          "ip=${config.networking.primaryIPAddress}:::255.255.255.0::eth1:none"
-        ];
-
-        # defaults to true, puts some code in the initrd that tries to mount an overlayfs on /nix/store
-        virtualisation.writableStore = false;
-
-        fileSystems = lib.mkOverride 5 {
-          "/" = {
-            fsType = "xfs";
-            device = "/dev/sda";
-            options = [ "_netdev" ];
-          };
-        };
-
-        # No SCSI support in systemd stage 1 at present.
-        boot.initrd.systemd.enable = false;
-        boot.iscsi-initiator = {
-          discoverPortal = "target";
-          name = initiatorName;
-          target = targetName;
-        };
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      target.start()
-      target.wait_for_unit("iscsi-target.service")
-
-      initiatorAuto.start()
-
-      initiatorAuto.wait_for_unit("iscsid.service")
-      initiatorAuto.wait_for_unit("iscsi.service")
-      initiatorAuto.get_unit_info("iscsi")
-
-      initiatorAuto.succeed("set -x; while ! test -e /dev/sda; do sleep 1; done")
-
-      initiatorAuto.succeed("mkfs.xfs /dev/sda")
-      initiatorAuto.succeed("mkdir /mnt && mount /dev/sda /mnt")
-      initiatorAuto.succeed(
-          "nixos-install --no-bootloader --no-root-passwd --system ${nodes.initiatorRootDisk.system.build.toplevel}"
-      )
-      initiatorAuto.succeed("umount /mnt && rmdir /mnt")
-      initiatorAuto.shutdown()
-
-      initiatorRootDisk.start()
-      initiatorRootDisk.wait_for_unit("multi-user.target")
-      initiatorRootDisk.wait_for_unit("iscsid")
-      initiatorRootDisk.succeed("touch test")
-      initiatorRootDisk.shutdown()
-    '';
-}
