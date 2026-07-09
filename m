From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ceph.tests: Rename FileStore tests to *-deprecated-filestore
Date: Thu, 09 Jul 2026 12:36:15 +0000
Message-ID: <539972.patch.95f4965c2874@nixpkgs.nixlore.dev>
In-Reply-To: <539972@nixpkgs.nixlore.dev>
References: <539972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539972/commits/95f4965c287432364c0ead4bd4371df0abd1fc39
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes clear that there's not much point contributing new features to those.

(cherry picked from commit d8d39bd436acf52676faaf4803fafa850ba58f9b)
---
 nixos/tests/all-tests.nix                     |   8 +-
 .../ceph-multi-node-deprecated-filestore.nix  | 291 ++++++++++++++++++
 nixos/tests/ceph-multi-node.nix               | 290 -----------------
 .../ceph-single-node-deprecated-filestore.nix | 288 +++++++++++++++++
 nixos/tests/ceph-single-node.nix              | 288 -----------------
 pkgs/by-name/ce/ceph/ceph.nix                 |   4 +-
 6 files changed, 587 insertions(+), 582 deletions(-)
 create mode 100644 nixos/tests/ceph-multi-node-deprecated-filestore.nix
 delete mode 100644 nixos/tests/ceph-multi-node.nix
 create mode 100644 nixos/tests/ceph-single-node-deprecated-filestore.nix
 delete mode 100644 nixos/tests/ceph-single-node.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 26030f3f2b6c..5cc43cd071cf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -329,8 +329,8 @@ in
   };
   castopod = runTest ./castopod.nix;
   centrifugo = runTest ./centrifugo.nix;
-  ceph-multi-node = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix;
-  ceph-single-node = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node.nix;
+  ceph-multi-node-deprecated-filestore =
+    runTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node-deprecated-filestore.nix;
   ceph-single-node-bluestore = runTestOn [
     "aarch64-linux"
     "x86_64-linux"
@@ -339,6 +339,10 @@ in
     "aarch64-linux"
     "x86_64-linux"
   ] ./ceph-single-node-bluestore-dmcrypt.nix;
+  ceph-single-node-deprecated-filestore = runTestOn [
+    "aarch64-linux"
+    "x86_64-linux"
+  ] ./ceph-single-node-deprecated-filestore.nix;
   certmgr = import ./certmgr.nix { inherit pkgs runTest; };
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
diff --git a/nixos/tests/ceph-multi-node-deprecated-filestore.nix b/nixos/tests/ceph-multi-node-deprecated-filestore.nix
new file mode 100644
index 000000000000..992a74f72972
--- /dev/null
+++ b/nixos/tests/ceph-multi-node-deprecated-filestore.nix
@@ -0,0 +1,291 @@
+# Tests the legacy FileStore OSD backend.
+{ lib, ... }:
+let
+  cfg = {
+    clusterId = "066ae264-2a5d-4729-8001-6ad265f50b03";
+    monA = {
+      name = "a";
+      ip = "192.168.1.1";
+    };
+    osd0 = {
+      name = "0";
+      ip = "192.168.1.2";
+      key = "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==";
+      uuid = "55ba2294-3e24-478f-bee0-9dca4c231dd9";
+    };
+    osd1 = {
+      name = "1";
+      ip = "192.168.1.3";
+      key = "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==";
+      uuid = "5e97a838-85b6-43b0-8950-cb56d554d1e5";
+    };
+    osd2 = {
+      name = "2";
+      ip = "192.168.1.4";
+      key = "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==";
+      uuid = "ea999274-13d0-4dd5-9af9-ad25a324f72f";
+    };
+  };
+  generateCephConfig =
+    { daemonConfig }:
+    {
+      enable = true;
+      global = {
+        fsid = cfg.clusterId;
+        monHost = cfg.monA.ip;
+        monInitialMembers = cfg.monA.name;
+      };
+    }
+    // daemonConfig;
+
+  generateHost =
+    { cephConfig, networkConfig }:
+    { pkgs, ... }:
+    {
+      virtualisation = {
+        emptyDiskImages = [ 20480 ];
+        vlans = [ 1 ];
+      };
+
+      networking = networkConfig;
+
+      environment.systemPackages = with pkgs; [
+        bash
+        sudo
+        ceph
+        xfsprogs
+        netcat
+      ];
+
+      boot.kernelModules = [ "xfs" ];
+
+      services.ceph = cephConfig;
+    };
+
+  networkMonA = {
+    dhcpcd.enable = false;
+    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
+      {
+        address = cfg.monA.ip;
+        prefixLength = 24;
+      }
+    ];
+    firewall = {
+      allowedTCPPorts = [
+        6789
+        3300
+      ];
+      allowedTCPPortRanges = [
+        {
+          from = 6800;
+          to = 7300;
+        }
+      ];
+    };
+  };
+  cephConfigMonA = generateCephConfig {
+    daemonConfig = {
+      mon = {
+        enable = true;
+        daemons = [ cfg.monA.name ];
+      };
+      mgr = {
+        enable = true;
+        daemons = [ cfg.monA.name ];
+      };
+    };
+  };
+
+  networkOsd = osd: {
+    dhcpcd.enable = false;
+    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
+      {
+        address = osd.ip;
+        prefixLength = 24;
+      }
+    ];
+    firewall = {
+      allowedTCPPortRanges = [
+        {
+          from = 6800;
+          to = 7300;
+        }
+      ];
+    };
+  };
+
+  cephConfigOsd =
+    osd:
+    generateCephConfig {
+      daemonConfig = {
+        osd = {
+          enable = true;
+          daemons = [ osd.name ];
+        };
+      };
+    };
+
+  # Following deployment is based on the manual deployment described here:
+  # https://docs.ceph.com/docs/master/install/manual-deployment/
+  # For other ways to deploy a ceph cluster, look at the documentation at
+  # https://docs.ceph.com/docs/master/
+  testscript =
+    { ... }:
+    ''
+      start_all()
+
+      monA.wait_for_unit("network.target")
+      osd0.wait_for_unit("network.target")
+      osd1.wait_for_unit("network.target")
+      osd2.wait_for_unit("network.target")
+
+      # Bootstrap ceph-mon daemon
+      monA.succeed(
+          "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
+          "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
+          "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
+          "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
+          "sudo -u ceph ceph-mon --mkfs -i ${cfg.monA.name} --monmap /tmp/monmap --keyring /tmp/ceph.mon.keyring",
+          "sudo -u ceph mkdir -p /var/lib/ceph/mgr/ceph-${cfg.monA.name}/",
+          "sudo -u ceph touch /var/lib/ceph/mon/ceph-${cfg.monA.name}/done",
+          "systemctl start ceph-mon-${cfg.monA.name}",
+      )
+      monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
+      monA.succeed("ceph mon enable-msgr2")
+      monA.succeed("ceph config set mon auth_allow_insecure_global_id_reclaim false")
+
+      # Can't check ceph status until a mon is up
+      monA.succeed("ceph -s | grep 'mon: 1 daemons'")
+
+      # Start the ceph-mgr daemon, it has no deps and hardly any setup
+      monA.succeed(
+          "ceph auth get-or-create mgr.${cfg.monA.name} mon 'allow profile mgr' osd 'allow *' mds 'allow *' > /var/lib/ceph/mgr/ceph-${cfg.monA.name}/keyring",
+          "sync",  # to ensure shell redirection above is durable
+          "systemctl start ceph-mgr-${cfg.monA.name}",
+      )
+      monA.wait_for_unit("ceph-mgr-a")
+      monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
+      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+
+      # Send the admin keyring to the OSD machines
+      monA.succeed("cp /etc/ceph/ceph.client.admin.keyring /tmp/shared")
+      osd0.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
+      osd1.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
+      osd2.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
+
+      # Bootstrap OSDs
+      osd0.succeed(
+          "mkfs.xfs /dev/vdb",
+          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
+          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
+          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd0.name}/keyring --name osd.${cfg.osd0.name} --add-key ${cfg.osd0.key}",
+          'echo \'{"cephx_secret": "${cfg.osd0.key}"}\' | ceph osd new ${cfg.osd0.uuid} -i -',
+      )
+      osd1.succeed(
+          "mkfs.xfs /dev/vdb",
+          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd1.name}/keyring --name osd.${cfg.osd1.name} --add-key ${cfg.osd1.key}",
+          'echo \'{"cephx_secret": "${cfg.osd1.key}"}\' | ceph osd new ${cfg.osd1.uuid} -i -',
+      )
+      osd2.succeed(
+          "mkfs.xfs /dev/vdb",
+          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
+          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
+          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd2.name}/keyring --name osd.${cfg.osd2.name} --add-key ${cfg.osd2.key}",
+          'echo \'{"cephx_secret": "${cfg.osd2.key}"}\' | ceph osd new ${cfg.osd2.uuid} -i -',
+      )
+
+      # We `sync` so that the config survives the forced crashes below.
+      osd0.succeed(
+          "ceph-osd -i ${cfg.osd0.name} --mkfs --osd-uuid ${cfg.osd0.uuid}",
+          "chown -R ceph:ceph /var/lib/ceph/osd",
+          "sync",
+          "systemctl start ceph-osd-${cfg.osd0.name}",
+      )
+      osd1.succeed(
+          "ceph-osd -i ${cfg.osd1.name} --mkfs --osd-uuid ${cfg.osd1.uuid}",
+          "chown -R ceph:ceph /var/lib/ceph/osd",
+          "sync",
+          "systemctl start ceph-osd-${cfg.osd1.name}",
+      )
+      osd2.succeed(
+          "ceph-osd -i ${cfg.osd2.name} --mkfs --osd-uuid ${cfg.osd2.uuid}",
+          "chown -R ceph:ceph /var/lib/ceph/osd",
+          "sync",
+          "systemctl start ceph-osd-${cfg.osd2.name}",
+      )
+      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
+      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+
+      monA.succeed(
+          "ceph osd pool create multi-node-test 32 32",
+          "ceph osd pool ls | grep 'multi-node-test'",
+
+          # We need to enable an application on the pool, otherwise it will
+          # stay unhealthy in state POOL_APP_NOT_ENABLED.
+          # Creating a CephFS would do this automatically, but we haven't done that here.
+          # See: https://docs.ceph.com/en/reef/rados/operations/pools/#associating-a-pool-with-an-application
+          # We use the custom application name "nixos-test" for this.
+          "ceph osd pool application enable multi-node-test nixos-test",
+
+          "ceph osd pool rename multi-node-test multi-node-other-test",
+          "ceph osd pool ls | grep 'multi-node-other-test'",
+      )
+      monA.wait_until_succeeds("ceph -s | grep '2 pools, 33 pgs'")
+      monA.succeed("ceph osd pool set multi-node-other-test size 2")
+      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+      monA.wait_until_succeeds("ceph -s | grep '33 active+clean'")
+      monA.fail(
+          "ceph osd pool ls | grep 'multi-node-test'",
+          "ceph osd pool delete multi-node-other-test multi-node-other-test --yes-i-really-really-mean-it",
+      )
+
+      # Shut down ceph on all machines in a very unpolite way
+      monA.crash()
+      osd0.crash()
+      osd1.crash()
+      osd2.crash()
+
+      # Start it up
+      osd0.start()
+      osd1.start()
+      osd2.start()
+      monA.start()
+
+      # Ensure the cluster comes back up again
+      monA.succeed("ceph -s | grep 'mon: 1 daemons'")
+      monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
+      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
+      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+    '';
+in
+{
+  name = "basic-multi-node-ceph-cluster-deprecated-filestore";
+  meta = with lib.maintainers; {
+    maintainers = [ lejonet ];
+  };
+
+  nodes = {
+    monA = generateHost {
+      cephConfig = cephConfigMonA;
+      networkConfig = networkMonA;
+    };
+    osd0 = generateHost {
+      cephConfig = cephConfigOsd cfg.osd0;
+      networkConfig = networkOsd cfg.osd0;
+    };
+    osd1 = generateHost {
+      cephConfig = cephConfigOsd cfg.osd1;
+      networkConfig = networkOsd cfg.osd1;
+    };
+    osd2 = generateHost {
+      cephConfig = cephConfigOsd cfg.osd2;
+      networkConfig = networkOsd cfg.osd2;
+    };
+  };
+
+  testScript = testscript;
+}
diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
deleted file mode 100644
index 35e6cb73c1c4..000000000000
--- a/nixos/tests/ceph-multi-node.nix
+++ /dev/null
@@ -1,290 +0,0 @@
-{ lib, ... }:
-let
-  cfg = {
-    clusterId = "066ae264-2a5d-4729-8001-6ad265f50b03";
-    monA = {
-      name = "a";
-      ip = "192.168.1.1";
-    };
-    osd0 = {
-      name = "0";
-      ip = "192.168.1.2";
-      key = "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==";
-      uuid = "55ba2294-3e24-478f-bee0-9dca4c231dd9";
-    };
-    osd1 = {
-      name = "1";
-      ip = "192.168.1.3";
-      key = "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==";
-      uuid = "5e97a838-85b6-43b0-8950-cb56d554d1e5";
-    };
-    osd2 = {
-      name = "2";
-      ip = "192.168.1.4";
-      key = "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==";
-      uuid = "ea999274-13d0-4dd5-9af9-ad25a324f72f";
-    };
-  };
-  generateCephConfig =
-    { daemonConfig }:
-    {
-      enable = true;
-      global = {
-        fsid = cfg.clusterId;
-        monHost = cfg.monA.ip;
-        monInitialMembers = cfg.monA.name;
-      };
-    }
-    // daemonConfig;
-
-  generateHost =
-    { cephConfig, networkConfig }:
-    { pkgs, ... }:
-    {
-      virtualisation = {
-        emptyDiskImages = [ 20480 ];
-        vlans = [ 1 ];
-      };
-
-      networking = networkConfig;
-
-      environment.systemPackages = with pkgs; [
-        bash
-        sudo
-        ceph
-        xfsprogs
-        netcat
-      ];
-
-      boot.kernelModules = [ "xfs" ];
-
-      services.ceph = cephConfig;
-    };
-
-  networkMonA = {
-    dhcpcd.enable = false;
-    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
-      {
-        address = cfg.monA.ip;
-        prefixLength = 24;
-      }
-    ];
-    firewall = {
-      allowedTCPPorts = [
-        6789
-        3300
-      ];
-      allowedTCPPortRanges = [
-        {
-          from = 6800;
-          to = 7300;
-        }
-      ];
-    };
-  };
-  cephConfigMonA = generateCephConfig {
-    daemonConfig = {
-      mon = {
-        enable = true;
-        daemons = [ cfg.monA.name ];
-      };
-      mgr = {
-        enable = true;
-        daemons = [ cfg.monA.name ];
-      };
-    };
-  };
-
-  networkOsd = osd: {
-    dhcpcd.enable = false;
-    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
-      {
-        address = osd.ip;
-        prefixLength = 24;
-      }
-    ];
-    firewall = {
-      allowedTCPPortRanges = [
-        {
-          from = 6800;
-          to = 7300;
-        }
-      ];
-    };
-  };
-
-  cephConfigOsd =
-    osd:
-    generateCephConfig {
-      daemonConfig = {
-        osd = {
-          enable = true;
-          daemons = [ osd.name ];
-        };
-      };
-    };
-
-  # Following deployment is based on the manual deployment described here:
-  # https://docs.ceph.com/docs/master/install/manual-deployment/
-  # For other ways to deploy a ceph cluster, look at the documentation at
-  # https://docs.ceph.com/docs/master/
-  testscript =
-    { ... }:
-    ''
-      start_all()
-
-      monA.wait_for_unit("network.target")
-      osd0.wait_for_unit("network.target")
-      osd1.wait_for_unit("network.target")
-      osd2.wait_for_unit("network.target")
-
-      # Bootstrap ceph-mon daemon
-      monA.succeed(
-          "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
-          "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
-          "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
-          "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
-          "sudo -u ceph ceph-mon --mkfs -i ${cfg.monA.name} --monmap /tmp/monmap --keyring /tmp/ceph.mon.keyring",
-          "sudo -u ceph mkdir -p /var/lib/ceph/mgr/ceph-${cfg.monA.name}/",
-          "sudo -u ceph touch /var/lib/ceph/mon/ceph-${cfg.monA.name}/done",
-          "systemctl start ceph-mon-${cfg.monA.name}",
-      )
-      monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
-      monA.succeed("ceph mon enable-msgr2")
-      monA.succeed("ceph config set mon auth_allow_insecure_global_id_reclaim false")
-
-      # Can't check ceph status until a mon is up
-      monA.succeed("ceph -s | grep 'mon: 1 daemons'")
-
-      # Start the ceph-mgr daemon, it has no deps and hardly any setup
-      monA.succeed(
-          "ceph auth get-or-create mgr.${cfg.monA.name} mon 'allow profile mgr' osd 'allow *' mds 'allow *' > /var/lib/ceph/mgr/ceph-${cfg.monA.name}/keyring",
-          "sync",  # to ensure shell redirection above is durable
-          "systemctl start ceph-mgr-${cfg.monA.name}",
-      )
-      monA.wait_for_unit("ceph-mgr-a")
-      monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
-      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-
-      # Send the admin keyring to the OSD machines
-      monA.succeed("cp /etc/ceph/ceph.client.admin.keyring /tmp/shared")
-      osd0.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
-      osd1.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
-      osd2.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
-
-      # Bootstrap OSDs
-      osd0.succeed(
-          "mkfs.xfs /dev/vdb",
-          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
-          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
-          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd0.name}/keyring --name osd.${cfg.osd0.name} --add-key ${cfg.osd0.key}",
-          'echo \'{"cephx_secret": "${cfg.osd0.key}"}\' | ceph osd new ${cfg.osd0.uuid} -i -',
-      )
-      osd1.succeed(
-          "mkfs.xfs /dev/vdb",
-          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
-          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
-          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd1.name}/keyring --name osd.${cfg.osd1.name} --add-key ${cfg.osd1.key}",
-          'echo \'{"cephx_secret": "${cfg.osd1.key}"}\' | ceph osd new ${cfg.osd1.uuid} -i -',
-      )
-      osd2.succeed(
-          "mkfs.xfs /dev/vdb",
-          "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
-          "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
-          "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd2.name}/keyring --name osd.${cfg.osd2.name} --add-key ${cfg.osd2.key}",
-          'echo \'{"cephx_secret": "${cfg.osd2.key}"}\' | ceph osd new ${cfg.osd2.uuid} -i -',
-      )
-
-      # We `sync` so that the config survives the forced crashes below.
-      osd0.succeed(
-          "ceph-osd -i ${cfg.osd0.name} --mkfs --osd-uuid ${cfg.osd0.uuid}",
-          "chown -R ceph:ceph /var/lib/ceph/osd",
-          "sync",
-          "systemctl start ceph-osd-${cfg.osd0.name}",
-      )
-      osd1.succeed(
-          "ceph-osd -i ${cfg.osd1.name} --mkfs --osd-uuid ${cfg.osd1.uuid}",
-          "chown -R ceph:ceph /var/lib/ceph/osd",
-          "sync",
-          "systemctl start ceph-osd-${cfg.osd1.name}",
-      )
-      osd2.succeed(
-          "ceph-osd -i ${cfg.osd2.name} --mkfs --osd-uuid ${cfg.osd2.uuid}",
-          "chown -R ceph:ceph /var/lib/ceph/osd",
-          "sync",
-          "systemctl start ceph-osd-${cfg.osd2.name}",
-      )
-      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
-      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-
-      monA.succeed(
-          "ceph osd pool create multi-node-test 32 32",
-          "ceph osd pool ls | grep 'multi-node-test'",
-
-          # We need to enable an application on the pool, otherwise it will
-          # stay unhealthy in state POOL_APP_NOT_ENABLED.
-          # Creating a CephFS would do this automatically, but we haven't done that here.
-          # See: https://docs.ceph.com/en/reef/rados/operations/pools/#associating-a-pool-with-an-application
-          # We use the custom application name "nixos-test" for this.
-          "ceph osd pool application enable multi-node-test nixos-test",
-
-          "ceph osd pool rename multi-node-test multi-node-other-test",
-          "ceph osd pool ls | grep 'multi-node-other-test'",
-      )
-      monA.wait_until_succeeds("ceph -s | grep '2 pools, 33 pgs'")
-      monA.succeed("ceph osd pool set multi-node-other-test size 2")
-      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-      monA.wait_until_succeeds("ceph -s | grep '33 active+clean'")
-      monA.fail(
-          "ceph osd pool ls | grep 'multi-node-test'",
-          "ceph osd pool delete multi-node-other-test multi-node-other-test --yes-i-really-really-mean-it",
-      )
-
-      # Shut down ceph on all machines in a very unpolite way
-      monA.crash()
-      osd0.crash()
-      osd1.crash()
-      osd2.crash()
-
-      # Start it up
-      osd0.start()
-      osd1.start()
-      osd2.start()
-      monA.start()
-
-      # Ensure the cluster comes back up again
-      monA.succeed("ceph -s | grep 'mon: 1 daemons'")
-      monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
-      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
-      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-    '';
-in
-{
-  name = "basic-multi-node-ceph-cluster";
-  meta = with lib.maintainers; {
-    maintainers = [ lejonet ];
-  };
-
-  nodes = {
-    monA = generateHost {
-      cephConfig = cephConfigMonA;
-      networkConfig = networkMonA;
-    };
-    osd0 = generateHost {
-      cephConfig = cephConfigOsd cfg.osd0;
-      networkConfig = networkOsd cfg.osd0;
-    };
-    osd1 = generateHost {
-      cephConfig = cephConfigOsd cfg.osd1;
-      networkConfig = networkOsd cfg.osd1;
-    };
-    osd2 = generateHost {
-      cephConfig = cephConfigOsd cfg.osd2;
-      networkConfig = networkOsd cfg.osd2;
-    };
-  };
-
-  testScript = testscript;
-}
diff --git a/nixos/tests/ceph-single-node-deprecated-filestore.nix b/nixos/tests/ceph-single-node-deprecated-filestore.nix
new file mode 100644
index 000000000000..c08238559155
--- /dev/null
+++ b/nixos/tests/ceph-single-node-deprecated-filestore.nix
@@ -0,0 +1,288 @@
+{ lib, ... }:
+
+let
+  cfg = {
+    clusterId = "066ae264-2a5d-4729-8001-6ad265f50b03";
+    monA = {
+      name = "a";
+      ip = "192.168.1.1";
+    };
+    osd0 = {
+      name = "0";
+      key = "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==";
+      uuid = "55ba2294-3e24-478f-bee0-9dca4c231dd9";
+    };
+    osd1 = {
+      name = "1";
+      key = "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==";
+      uuid = "5e97a838-85b6-43b0-8950-cb56d554d1e5";
+    };
+    osd2 = {
+      name = "2";
+      key = "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==";
+      uuid = "ea999274-13d0-4dd5-9af9-ad25a324f72f";
+    };
+  };
+  generateCephConfig =
+    { daemonConfig }:
+    {
+      enable = true;
+      global = {
+        fsid = cfg.clusterId;
+        monHost = cfg.monA.ip;
+        monInitialMembers = cfg.monA.name;
+      };
+    }
+    // daemonConfig;
+
+  generateHost =
+    {
+      cephConfig,
+      networkConfig,
+    }:
+    { pkgs, ... }:
+    {
+      virtualisation = {
+        memorySize = 2048;
+        emptyDiskImages = [
+          20480
+          20480
+          20480
+        ];
+        vlans = [ 1 ];
+      };
+
+      networking = networkConfig;
+
+      environment.systemPackages = with pkgs; [
+        bash
+        sudo
+        ceph
+        xfsprogs
+      ];
+
+      boot.kernelModules = [ "xfs" ];
+
+      services.ceph = cephConfig;
+    };
+
+  networkMonA = {
+    dhcpcd.enable = false;
+    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
+      {
+        address = cfg.monA.ip;
+        prefixLength = 24;
+      }
+    ];
+  };
+  cephConfigMonA = generateCephConfig {
+    daemonConfig = {
+      mon = {
+        enable = true;
+        daemons = [ cfg.monA.name ];
+      };
+      mgr = {
+        enable = true;
+        daemons = [ cfg.monA.name ];
+      };
+      osd = {
+        enable = true;
+        daemons = [
+          cfg.osd0.name
+          cfg.osd1.name
+          cfg.osd2.name
+        ];
+      };
+      rgw = {
+        enable = true;
+        daemons = [ cfg.monA.name ];
+      };
+    };
+  };
+
+  # Following deployment is based on the manual deployment described here:
+  # https://docs.ceph.com/docs/master/install/manual-deployment/
+  # For other ways to deploy a ceph cluster, look at the documentation at
+  # https://docs.ceph.com/docs/master/
+  testScript = ''
+    import json
+
+    start_all()
+
+    monA.wait_for_unit("network.target")
+
+    # Bootstrap ceph-mon daemon
+    monA.succeed(
+        "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
+        "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
+        "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
+        "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
+        "sudo -u ceph ceph-mon --mkfs -i ${cfg.monA.name} --monmap /tmp/monmap --keyring /tmp/ceph.mon.keyring",
+        "sudo -u ceph touch /var/lib/ceph/mon/ceph-${cfg.monA.name}/done",
+        "systemctl start ceph-mon-${cfg.monA.name}",
+    )
+    monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
+    monA.succeed("ceph mon enable-msgr2")
+    monA.succeed("ceph config set mon auth_allow_insecure_global_id_reclaim false")
+
+    # Can't check ceph status until a mon is up
+    monA.succeed("ceph -s | grep 'mon: 1 daemons'")
+
+    # Start the ceph-mgr daemon, after copying in the keyring
+    monA.succeed(
+        "sudo -u ceph mkdir -p /var/lib/ceph/mgr/ceph-${cfg.monA.name}/",
+        "ceph auth get-or-create mgr.${cfg.monA.name} mon 'allow profile mgr' osd 'allow *' mds 'allow *' > /var/lib/ceph/mgr/ceph-${cfg.monA.name}/keyring",
+        "systemctl start ceph-mgr-${cfg.monA.name}",
+    )
+    monA.wait_for_unit("ceph-mgr-a")
+    monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
+    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+
+    # Bootstrap OSDs
+    monA.succeed(
+        "mkfs.xfs /dev/vdb",
+        "mkfs.xfs /dev/vdc",
+        "mkfs.xfs /dev/vdd",
+        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
+        "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
+        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+        "mount /dev/vdc /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
+        "mount /dev/vdd /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
+        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd0.name}/keyring --name osd.${cfg.osd0.name} --add-key ${cfg.osd0.key}",
+        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd1.name}/keyring --name osd.${cfg.osd1.name} --add-key ${cfg.osd1.key}",
+        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd2.name}/keyring --name osd.${cfg.osd2.name} --add-key ${cfg.osd2.key}",
+        'echo \'{"cephx_secret": "${cfg.osd0.key}"}\' | ceph osd new ${cfg.osd0.uuid} -i -',
+        'echo \'{"cephx_secret": "${cfg.osd1.key}"}\' | ceph osd new ${cfg.osd1.uuid} -i -',
+        'echo \'{"cephx_secret": "${cfg.osd2.key}"}\' | ceph osd new ${cfg.osd2.uuid} -i -',
+    )
+
+    # Initialize the OSDs with regular filestore
+    monA.succeed(
+        "ceph-osd -i ${cfg.osd0.name} --mkfs --osd-uuid ${cfg.osd0.uuid}",
+        "ceph-osd -i ${cfg.osd1.name} --mkfs --osd-uuid ${cfg.osd1.uuid}",
+        "ceph-osd -i ${cfg.osd2.name} --mkfs --osd-uuid ${cfg.osd2.uuid}",
+        "chown -R ceph:ceph /var/lib/ceph/osd",
+        "systemctl start ceph-osd-${cfg.osd0.name}",
+        "systemctl start ceph-osd-${cfg.osd1.name}",
+        "systemctl start ceph-osd-${cfg.osd2.name}",
+    )
+    monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
+    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+
+    monA.succeed(
+        "ceph osd pool create single-node-test 32 32",
+        "ceph osd pool ls | grep 'single-node-test'",
+
+        # We need to enable an application on the pool, otherwise it will
+        # stay unhealthy in state POOL_APP_NOT_ENABLED.
+        # Creating a CephFS would do this automatically, but we haven't done that here.
+        # See: https://docs.ceph.com/en/reef/rados/operations/pools/#associating-a-pool-with-an-application
+        # We use the custom application name "nixos-test" for this.
+        "ceph osd pool application enable single-node-test nixos-test",
+
+        "ceph osd pool rename single-node-test single-node-other-test",
+        "ceph osd pool ls | grep 'single-node-other-test'",
+    )
+    monA.wait_until_succeeds("ceph -s | grep '2 pools, 33 pgs'")
+    monA.succeed(
+        "ceph osd getcrushmap -o crush",
+        "crushtool -d crush -o decrushed",
+        "sed 's/step chooseleaf firstn 0 type host/step chooseleaf firstn 0 type osd/' decrushed > modcrush",
+        "crushtool -c modcrush -o recrushed",
+        "ceph osd setcrushmap -i recrushed",
+        "ceph osd pool set single-node-other-test size 2",
+    )
+    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+    monA.wait_until_succeeds("ceph -s | grep '33 active+clean'")
+    monA.fail(
+        "ceph osd pool ls | grep 'multi-node-test'",
+        "ceph osd pool delete single-node-other-test single-node-other-test --yes-i-really-really-mean-it",
+    )
+
+    # Bootstrap RGW
+    monA.succeed(
+        "sudo -u ceph mkdir -p /var/lib/ceph/radosgw/ceph-${cfg.monA.name}",
+        "ceph auth get-or-create client.${cfg.monA.name} osd 'allow rwx' mon 'allow rw' > /var/lib/ceph/radosgw/ceph-${cfg.monA.name}/keyring",
+        "chown ceph:ceph /var/lib/ceph/radosgw/ceph-${cfg.monA.name}/keyring",
+        "systemctl start ceph-rgw-${cfg.monA.name}",
+    )
+    monA.wait_for_unit("ceph-rgw-${cfg.monA.name}")
+    monA.wait_for_open_port(7480)
+
+    # Shut down ceph by stopping ceph.target.
+    monA.succeed("systemctl stop ceph.target")
+
+    # Start it up
+    monA.succeed("systemctl start ceph.target")
+    monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
+    monA.wait_for_unit("ceph-mgr-${cfg.monA.name}")
+    monA.wait_for_unit("ceph-osd-${cfg.osd0.name}")
+    monA.wait_for_unit("ceph-osd-${cfg.osd1.name}")
+    monA.wait_for_unit("ceph-osd-${cfg.osd2.name}")
+    monA.wait_for_unit("ceph-rgw-${cfg.monA.name}")
+
+    # Ensure the cluster comes back up again
+    monA.succeed("ceph -s | grep 'mon: 1 daemons'")
+    monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
+    monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
+    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
+    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+
+    # Enable the dashboard and recheck health
+    monA.succeed(
+        "ceph mgr module enable dashboard",
+        "ceph config set mgr mgr/dashboard/ssl false",
+        # default is 8080 but it's better to be explicit
+        "ceph config set mgr mgr/dashboard/server_port 8080",
+    )
+    monA.wait_for_open_port(8080)
+    monA.wait_until_succeeds("curl -q --fail http://localhost:8080")
+    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
+
+    # Initialize dashboard creds
+    monA.succeed(
+        "echo 'foo bar baz qux' > /tmp/dashboard_pw",
+        "ceph dashboard ac-user-create admin -i /tmp/dashboard_pw administrator",
+        "ceph dashboard set-rgw-credentials",
+    )
+
+    # Get dashboard auth token
+    auth_payload = json.dumps({"username": "admin", "password": "foo bar baz qux"})
+    auth_response = json.loads(monA.succeed(
+        f"curl --fail -s -X POST -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Content-Type: application/json' -d '{auth_payload}' http://localhost:8080/api/auth",
+    ))
+    token = auth_response["token"]
+
+    # Check cluster health via dashboard API
+    health = json.loads(monA.succeed(
+        f"curl --fail -s -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Authorization: Bearer {token}' http://localhost:8080/api/health/minimal",
+    ))
+    assert health["health"]["status"] == "HEALTH_OK"
+
+    # List daemons via REST API
+    rgw_daemons = json.loads(monA.succeed(
+        f"curl --fail -s -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Authorization: Bearer {token}' http://localhost:8080/api/rgw/daemon",
+    ))
+    assert rgw_daemons[0]["id"] == "a"
+  '';
+in
+{
+  name = "basic-single-node-ceph-cluster-deprecated-filestore";
+  meta = with lib.maintainers; {
+    maintainers = [
+      lejonet
+      johanot
+    ];
+  };
+
+  nodes = {
+    monA = generateHost {
+      cephConfig = cephConfigMonA;
+      networkConfig = networkMonA;
+    };
+  };
+
+  inherit testScript;
+}
diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
deleted file mode 100644
index c7d822230fde..000000000000
--- a/nixos/tests/ceph-single-node.nix
+++ /dev/null
@@ -1,288 +0,0 @@
-{ lib, ... }:
-
-let
-  cfg = {
-    clusterId = "066ae264-2a5d-4729-8001-6ad265f50b03";
-    monA = {
-      name = "a";
-      ip = "192.168.1.1";
-    };
-    osd0 = {
-      name = "0";
-      key = "AQBCEJNa3s8nHRAANvdsr93KqzBznuIWm2gOGg==";
-      uuid = "55ba2294-3e24-478f-bee0-9dca4c231dd9";
-    };
-    osd1 = {
-      name = "1";
-      key = "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==";
-      uuid = "5e97a838-85b6-43b0-8950-cb56d554d1e5";
-    };
-    osd2 = {
-      name = "2";
-      key = "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==";
-      uuid = "ea999274-13d0-4dd5-9af9-ad25a324f72f";
-    };
-  };
-  generateCephConfig =
-    { daemonConfig }:
-    {
-      enable = true;
-      global = {
-        fsid = cfg.clusterId;
-        monHost = cfg.monA.ip;
-        monInitialMembers = cfg.monA.name;
-      };
-    }
-    // daemonConfig;
-
-  generateHost =
-    {
-      cephConfig,
-      networkConfig,
-    }:
-    { pkgs, ... }:
-    {
-      virtualisation = {
-        memorySize = 2048;
-        emptyDiskImages = [
-          20480
-          20480
-          20480
-        ];
-        vlans = [ 1 ];
-      };
-
-      networking = networkConfig;
-
-      environment.systemPackages = with pkgs; [
-        bash
-        sudo
-        ceph
-        xfsprogs
-      ];
-
-      boot.kernelModules = [ "xfs" ];
-
-      services.ceph = cephConfig;
-    };
-
-  networkMonA = {
-    dhcpcd.enable = false;
-    interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
-      {
-        address = cfg.monA.ip;
-        prefixLength = 24;
-      }
-    ];
-  };
-  cephConfigMonA = generateCephConfig {
-    daemonConfig = {
-      mon = {
-        enable = true;
-        daemons = [ cfg.monA.name ];
-      };
-      mgr = {
-        enable = true;
-        daemons = [ cfg.monA.name ];
-      };
-      osd = {
-        enable = true;
-        daemons = [
-          cfg.osd0.name
-          cfg.osd1.name
-          cfg.osd2.name
-        ];
-      };
-      rgw = {
-        enable = true;
-        daemons = [ cfg.monA.name ];
-      };
-    };
-  };
-
-  # Following deployment is based on the manual deployment described here:
-  # https://docs.ceph.com/docs/master/install/manual-deployment/
-  # For other ways to deploy a ceph cluster, look at the documentation at
-  # https://docs.ceph.com/docs/master/
-  testScript = ''
-    import json
-
-    start_all()
-
-    monA.wait_for_unit("network.target")
-
-    # Bootstrap ceph-mon daemon
-    monA.succeed(
-        "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
-        "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
-        "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
-        "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
-        "sudo -u ceph ceph-mon --mkfs -i ${cfg.monA.name} --monmap /tmp/monmap --keyring /tmp/ceph.mon.keyring",
-        "sudo -u ceph touch /var/lib/ceph/mon/ceph-${cfg.monA.name}/done",
-        "systemctl start ceph-mon-${cfg.monA.name}",
-    )
-    monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
-    monA.succeed("ceph mon enable-msgr2")
-    monA.succeed("ceph config set mon auth_allow_insecure_global_id_reclaim false")
-
-    # Can't check ceph status until a mon is up
-    monA.succeed("ceph -s | grep 'mon: 1 daemons'")
-
-    # Start the ceph-mgr daemon, after copying in the keyring
-    monA.succeed(
-        "sudo -u ceph mkdir -p /var/lib/ceph/mgr/ceph-${cfg.monA.name}/",
-        "ceph auth get-or-create mgr.${cfg.monA.name} mon 'allow profile mgr' osd 'allow *' mds 'allow *' > /var/lib/ceph/mgr/ceph-${cfg.monA.name}/keyring",
-        "systemctl start ceph-mgr-${cfg.monA.name}",
-    )
-    monA.wait_for_unit("ceph-mgr-a")
-    monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
-    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-
-    # Bootstrap OSDs
-    monA.succeed(
-        "mkfs.xfs /dev/vdb",
-        "mkfs.xfs /dev/vdc",
-        "mkfs.xfs /dev/vdd",
-        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
-        "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
-        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
-        "mount /dev/vdc /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
-        "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
-        "mount /dev/vdd /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
-        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd0.name}/keyring --name osd.${cfg.osd0.name} --add-key ${cfg.osd0.key}",
-        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd1.name}/keyring --name osd.${cfg.osd1.name} --add-key ${cfg.osd1.key}",
-        "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd2.name}/keyring --name osd.${cfg.osd2.name} --add-key ${cfg.osd2.key}",
-        'echo \'{"cephx_secret": "${cfg.osd0.key}"}\' | ceph osd new ${cfg.osd0.uuid} -i -',
-        'echo \'{"cephx_secret": "${cfg.osd1.key}"}\' | ceph osd new ${cfg.osd1.uuid} -i -',
-        'echo \'{"cephx_secret": "${cfg.osd2.key}"}\' | ceph osd new ${cfg.osd2.uuid} -i -',
-    )
-
-    # Initialize the OSDs with regular filestore
-    monA.succeed(
-        "ceph-osd -i ${cfg.osd0.name} --mkfs --osd-uuid ${cfg.osd0.uuid}",
-        "ceph-osd -i ${cfg.osd1.name} --mkfs --osd-uuid ${cfg.osd1.uuid}",
-        "ceph-osd -i ${cfg.osd2.name} --mkfs --osd-uuid ${cfg.osd2.uuid}",
-        "chown -R ceph:ceph /var/lib/ceph/osd",
-        "systemctl start ceph-osd-${cfg.osd0.name}",
-        "systemctl start ceph-osd-${cfg.osd1.name}",
-        "systemctl start ceph-osd-${cfg.osd2.name}",
-    )
-    monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
-    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-
-    monA.succeed(
-        "ceph osd pool create single-node-test 32 32",
-        "ceph osd pool ls | grep 'single-node-test'",
-
-        # We need to enable an application on the pool, otherwise it will
-        # stay unhealthy in state POOL_APP_NOT_ENABLED.
-        # Creating a CephFS would do this automatically, but we haven't done that here.
-        # See: https://docs.ceph.com/en/reef/rados/operations/pools/#associating-a-pool-with-an-application
-        # We use the custom application name "nixos-test" for this.
-        "ceph osd pool application enable single-node-test nixos-test",
-
-        "ceph osd pool rename single-node-test single-node-other-test",
-        "ceph osd pool ls | grep 'single-node-other-test'",
-    )
-    monA.wait_until_succeeds("ceph -s | grep '2 pools, 33 pgs'")
-    monA.succeed(
-        "ceph osd getcrushmap -o crush",
-        "crushtool -d crush -o decrushed",
-        "sed 's/step chooseleaf firstn 0 type host/step chooseleaf firstn 0 type osd/' decrushed > modcrush",
-        "crushtool -c modcrush -o recrushed",
-        "ceph osd setcrushmap -i recrushed",
-        "ceph osd pool set single-node-other-test size 2",
-    )
-    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-    monA.wait_until_succeeds("ceph -s | grep '33 active+clean'")
-    monA.fail(
-        "ceph osd pool ls | grep 'multi-node-test'",
-        "ceph osd pool delete single-node-other-test single-node-other-test --yes-i-really-really-mean-it",
-    )
-
-    # Bootstrap RGW
-    monA.succeed(
-        "sudo -u ceph mkdir -p /var/lib/ceph/radosgw/ceph-${cfg.monA.name}",
-        "ceph auth get-or-create client.${cfg.monA.name} osd 'allow rwx' mon 'allow rw' > /var/lib/ceph/radosgw/ceph-${cfg.monA.name}/keyring",
-        "chown ceph:ceph /var/lib/ceph/radosgw/ceph-${cfg.monA.name}/keyring",
-        "systemctl start ceph-rgw-${cfg.monA.name}",
-    )
-    monA.wait_for_unit("ceph-rgw-${cfg.monA.name}")
-    monA.wait_for_open_port(7480)
-
-    # Shut down ceph by stopping ceph.target.
-    monA.succeed("systemctl stop ceph.target")
-
-    # Start it up
-    monA.succeed("systemctl start ceph.target")
-    monA.wait_for_unit("ceph-mon-${cfg.monA.name}")
-    monA.wait_for_unit("ceph-mgr-${cfg.monA.name}")
-    monA.wait_for_unit("ceph-osd-${cfg.osd0.name}")
-    monA.wait_for_unit("ceph-osd-${cfg.osd1.name}")
-    monA.wait_for_unit("ceph-osd-${cfg.osd2.name}")
-    monA.wait_for_unit("ceph-rgw-${cfg.monA.name}")
-
-    # Ensure the cluster comes back up again
-    monA.succeed("ceph -s | grep 'mon: 1 daemons'")
-    monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
-    monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
-    monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
-    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-
-    # Enable the dashboard and recheck health
-    monA.succeed(
-        "ceph mgr module enable dashboard",
-        "ceph config set mgr mgr/dashboard/ssl false",
-        # default is 8080 but it's better to be explicit
-        "ceph config set mgr mgr/dashboard/server_port 8080",
-    )
-    monA.wait_for_open_port(8080)
-    monA.wait_until_succeeds("curl -q --fail http://localhost:8080")
-    monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
-
-    # Initialize dashboard creds
-    monA.succeed(
-        "echo 'foo bar baz qux' > /tmp/dashboard_pw",
-        "ceph dashboard ac-user-create admin -i /tmp/dashboard_pw administrator",
-        "ceph dashboard set-rgw-credentials",
-    )
-
-    # Get dashboard auth token
-    auth_payload = json.dumps({"username": "admin", "password": "foo bar baz qux"})
-    auth_response = json.loads(monA.succeed(
-        f"curl --fail -s -X POST -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Content-Type: application/json' -d '{auth_payload}' http://localhost:8080/api/auth",
-    ))
-    token = auth_response["token"]
-
-    # Check cluster health via dashboard API
-    health = json.loads(monA.succeed(
-        f"curl --fail -s -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Authorization: Bearer {token}' http://localhost:8080/api/health/minimal",
-    ))
-    assert health["health"]["status"] == "HEALTH_OK"
-
-    # List daemons via REST API
-    rgw_daemons = json.loads(monA.succeed(
-        f"curl --fail -s -H 'Accept: application/vnd.ceph.api.v1.0+json' -H 'Authorization: Bearer {token}' http://localhost:8080/api/rgw/daemon",
-    ))
-    assert rgw_daemons[0]["id"] == "a"
-  '';
-in
-{
-  name = "basic-single-node-ceph-cluster";
-  meta = with lib.maintainers; {
-    maintainers = [
-      lejonet
-      johanot
-    ];
-  };
-
-  nodes = {
-    monA = generateHost {
-      cephConfig = cephConfigMonA;
-      networkConfig = networkMonA;
-    };
-  };
-
-  inherit testScript;
-}
diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 0821b296aa4b..4d9c3c9744bc 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -393,10 +393,10 @@ stdenv.mkDerivation {
     pythonEnv = ceph-python-env;
     tests = {
       inherit (nixosTests)
-        ceph-multi-node
-        ceph-single-node
+        ceph-multi-node-deprecated-filestore
         ceph-single-node-bluestore
         ceph-single-node-bluestore-dmcrypt
+        ceph-single-node-deprecated-filestore
         ;
     };
   };
