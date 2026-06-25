From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs, nixosTests.zfs: add snapshot before activation option
Date: Thu, 25 Jun 2026 22:03:47 +0000
Message-ID: <535406.patch.67746a01f527@nixpkgs.nixlore.dev>
In-Reply-To: <535406@nixpkgs.nixlore.dev>
References: <535406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535406/commits/67746a01f5270738da8f8a624c5df8e53d48bcb6
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 123 +++++++++++++++++++
 nixos/tests/zfs.nix                     | 153 ++++++++++++++++++++++++
 2 files changed, 276 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 9355bdfc8340..8ba8c6330a97 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -18,6 +18,7 @@ let
   cfgScrub = config.services.zfs.autoScrub;
   cfgTrim = config.services.zfs.trim;
   cfgZED = config.services.zfs.zed;
+  cfgSBA = config.services.zfs.snapshotBeforeActivation;
 
   selectModulePackage = package: config.boot.kernelPackages.${package.kernelModuleAttribute};
   clevisDatasets = lib.attrNames (
@@ -262,6 +263,20 @@ let
           lib.err "this value is" (toString v);
     } "=";
   } cfgZED.settings;
+
+  datasetsSBA =
+    if cfgSBA.datasets != null then
+      cfgSBA.datasets
+    else
+      (lib.listToAttrs (
+        map (
+          n:
+          lib.nameValuePair n {
+            name = n;
+            recursive = null;
+          }
+        ) allPools
+      ));
 in
 
 {
@@ -659,6 +674,94 @@ in
         '';
       };
     };
+
+    services.zfs.snapshotBeforeActivation = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        description = ''
+          Take a snapshot of all datasets before activation.
+
+          If taking a snapshot failed, the activation will be aborted.
+        '';
+        default = false;
+      };
+
+      template = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Bash command to generate the snapshot name. $1 is the path to the new generation.
+
+          The default will produce a snapshot name like so:
+
+          ```text
+          pre-260625T071305-96vzsj6qmcpk4jhaqp24d60kvif92bai-nixos-system-hostname-26.11pre
+          ```
+        '';
+        default = ''pre-$(date --utc '+%y%m%dT%H%M%S')-$(basename "$1")'';
+      };
+
+      datasets = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.attrsOf (
+            lib.types.submodule (
+              { name, ... }:
+              {
+                options = {
+                  name = lib.mkOption {
+                    type = lib.types.str;
+                    description = ''
+                      Dataset name.
+
+                      By default, the attr name.
+                    '';
+                    example = "root/home";
+                    default = name;
+                  };
+
+                  recursive = lib.mkOption {
+                    type = lib.types.nullOr lib.types.bool;
+                    description = ''
+                      Sets whether or not to take a recursive snapshot of this dataset.
+
+                      If set to null, the default, then takes the value from the global
+                      `services.zfs.snapshotBeforeActivation.recursive` option.
+                    '';
+                    default = null;
+                  };
+                };
+              }
+            )
+          )
+        );
+        default = null;
+        example = {
+          "root/home" = { };
+          "root/var" = {
+            recursive = true;
+          };
+        };
+        description = ''
+          Defines all datasets to take a snapshot of.
+
+          If set to `null`, the default, uses all identified pools.
+
+          The snapshots are not recursive unless specificed in the `services.zfs.snapshotBeforeActivation.recursive` option,
+          which can also be overriden per dataset.
+        '';
+      };
+
+      recursive = lib.mkOption {
+        type = lib.types.bool;
+        description = ''
+          Sets whether or not to take a recursive snapshot of the datasets.
+
+          This sets the default and each dataset can override this value with the
+          `services.zfs.snapshotBeforeActivation.datasets.<name>.recursive` option.
+        '';
+        default = false;
+        example = true;
+      };
+    };
   };
 
   ###### implementation
@@ -1047,5 +1150,25 @@ in
         RandomizedDelaySec = cfgTrim.randomizedDelaySec;
       };
     })
+
+    (lib.mkIf (cfgZfs.enabled && cfgSBA.enable) {
+      system.preSwitchChecks."shb-zfs-snapshot" = (
+        ''
+          snapshot="${cfgSBA.template}"
+        ''
+        + (lib.concatMapStringsSep "\n" (
+          ds:
+          let
+            recursiveFlag = lib.optionalString (
+              if ds.recursive != null then ds.recursive else cfgSBA.recursive
+            ) "-r";
+          in
+          ''
+            echo "Taking ZFS snapshot {ds}@$snapshot"
+            zfs snapshot ${recursiveFlag} ${ds.name}@"$snapshot"
+          ''
+        ) (lib.attrValues datasetsSBA))
+      );
+    })
   ];
 }
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 9b4f4b8cbdc6..a341c914679e 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -335,4 +335,157 @@ in
       )
     '';
   };
+
+  snapshot-before-activation = runTest {
+    name = "snapshot-before-activation";
+    nodes = {
+      machine =
+        { pkgs, lib, ... }:
+        {
+          networking.hostId = "deadbeef";
+          boot.supportedFilesystems = [ "zfs" ];
+
+          virtualisation = {
+            emptyDiskImages = [
+              512
+              512
+            ];
+          };
+
+          boot.zfs.forceImportRoot = lib.mkDefault false;
+
+          systemd.services."zfs-zpool-create" = {
+            unitConfig.DefaultDependencies = false;
+            after = [ "systemd-modules-load.service" ];
+            requiredBy = [
+              "zfs-import-root.service"
+              "zfs-import-data.service"
+              "zfs-mount.service"
+            ];
+            before = [
+              "zfs-import-root.service"
+              "zfs-import-data.service"
+              "zfs-mount.service"
+            ];
+            script = ''
+              if [ ! -f /var/done ]; then
+                ${pkgs.zfs}/bin/zpool create -m none -O acltype=posixacl root /dev/vdb
+                ${pkgs.zfs}/bin/zpool create -m none -O acltype=posixacl data /dev/vdc
+                ${pkgs.zfs}/bin/zfs create root/one
+                ${pkgs.zfs}/bin/zfs create root/two
+                ${pkgs.zfs}/bin/zfs create data/one
+                ${pkgs.zfs}/bin/zfs create data/two
+                sync
+              fi
+              touch /var/done
+            '';
+          };
+
+          boot.zfs.extraPools = [
+            "root"
+            "data"
+          ];
+
+          services.zfs.snapshotBeforeActivation = {
+            enable = true;
+            recursive = true;
+          };
+
+          specialisation = {
+            all.configuration = { };
+            rootOnly.configuration = {
+              services.zfs.snapshotBeforeActivation = {
+                enable = true;
+                datasets = {
+                  "root" = { };
+                };
+                recursive = true;
+              };
+            };
+            dataNotRecursive.configuration = {
+              services.zfs.snapshotBeforeActivation = {
+                enable = true;
+                datasets = {
+                  "root" = { };
+                  "data" = {
+                    recursive = false;
+                  };
+                };
+                recursive = true;
+              };
+            };
+            fail.configuration = {
+              # A plus sign is not allowed as the snapshot name so it will make it fail.
+              services.zfs.snapshotBeforeActivation.template = "+";
+            };
+          };
+        };
+    };
+
+    testScript =
+      { nodes, ... }:
+      let
+        specialisations = "${nodes.machine.system.build.toplevel}/specialisation";
+        switch = name: "${specialisations}/${name}/bin/switch-to-configuration test";
+      in
+      ''
+        def assert_count_snapshots(name, count):
+            out = machine.succeed(f"zfs list -Ht snapshot {name}")
+            print(out)
+            got = len(out.splitlines())
+            if count != got:
+                raise Exception(f"Expected {count} dataset, got {got}")
+
+        start_all()
+        machine.wait_for_unit("default.target")
+
+        with subtest("no snapshot yet"):
+            print(machine.succeed("zpool list"))
+            print(machine.succeed("zfs list"))
+            assert_count_snapshots("root", 0)
+            assert_count_snapshots("root/one", 0)
+            assert_count_snapshots("root/two", 0)
+            assert_count_snapshots("data", 0)
+            assert_count_snapshots("data/one", 0)
+            assert_count_snapshots("data/two", 0)
+
+        machine.succeed("${switch "all"}")
+
+        with subtest("snapshot created for all"):
+            print(machine.succeed("zpool list"))
+            print(machine.succeed("zfs list"))
+            assert_count_snapshots("root", 1)
+            assert_count_snapshots("root/one", 1)
+            assert_count_snapshots("root/two", 1)
+            assert_count_snapshots("data", 1)
+            assert_count_snapshots("data/one", 1)
+            assert_count_snapshots("data/two", 1)
+
+        machine.succeed("${switch "rootOnly"}")
+
+        with subtest("snapshot created for root only"):
+            print(machine.succeed("zpool list"))
+            print(machine.succeed("zfs list"))
+            assert_count_snapshots("root", 2)
+            assert_count_snapshots("root/one", 2)
+            assert_count_snapshots("root/two", 2)
+            assert_count_snapshots("data", 1)
+            assert_count_snapshots("data/one", 1)
+            assert_count_snapshots("data/two", 1)
+
+        machine.succeed("${switch "dataNotRecursive"}")
+
+        with subtest("snapshot created for data not recursive"):
+            print(machine.succeed("zpool list"))
+            print(machine.succeed("zfs list"))
+            assert_count_snapshots("root", 3)
+            assert_count_snapshots("root/one", 3)
+            assert_count_snapshots("root/two", 3)
+            assert_count_snapshots("data", 2)
+            assert_count_snapshots("data/one", 1)
+            assert_count_snapshots("data/two", 1)
+
+        machine.fail("${switch "fail"}")
+      '';
+  };
 }
