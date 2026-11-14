From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 14 Nov 2026 15:28:06 +0000
Message-ID: <588236.patch.75bf60dde811@nixpkgs.nixlore.dev>
In-Reply-To: <588236@nixpkgs.nixlore.dev>
References: <588236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588236/commits/75bf60dde81163da0b51b95744f7fdc76bc53cc5
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now necessary because we removed a patch from systemd where we
made it search in its own outPath.
---
 nixos/modules/system/boot/networkd.nix | 40 ++++++++++++++++++++++----
 nixos/tests/systemd-networkd.nix       |  9 ++++++
 2 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 4db3f73133a5..453501873006 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4207,7 +4207,7 @@ let
   stage2Config =
     let
       cfg = config.systemd.network;
-      unitFiles = mkUnitFiles "" cfg;
+      unitFiles = (mkUpstreamUnitFiles "" config.systemd.package) // (mkUnitFiles "" cfg);
     in
     mkMerge [
       (commonConfig config)
@@ -4289,15 +4289,13 @@ let
 
       {
         systemd.network.enable = mkDefault config.boot.initrd.network.enable;
-        systemd.contents = mkUnitFiles "/etc/" cfg;
+        systemd.contents =
+          (mkUpstreamUnitFiles "/etc/" config.boot.initrd.systemd.package) // (mkUnitFiles "/etc/" cfg);
 
         # Networkd link files are used early by udev to set up interfaces early.
         # This must be done in stage 1 to avoid race conditions between udev and
         # network daemons.
         systemd.network.units = lib.filterAttrs (n: _: hasSuffix ".link" n) config.systemd.network.units;
-        systemd.storePaths = [
-          "${config.boot.initrd.systemd.package}/lib/systemd/network/99-default.link"
-        ];
       }
 
       (mkIf cfg.enable {
@@ -4345,6 +4343,38 @@ let
       })
     ];
 
+  upstreamUnits = [
+    "99-default.link"
+  ]
+  ++ lib.optionals config.systemd.package.withNetworkd [
+    "80-6rd-tunnel.link"
+    "80-6rd-tunnel.network"
+    "80-container-host0-tun.network"
+    "80-container-host0.network"
+    "80-container-vb.link"
+    "80-container-vb.network"
+    "80-container-ve.link"
+    "80-container-ve.network"
+    "80-container-vz.link"
+    "80-container-vz.network"
+    "80-namespace-ns-tun.link"
+    "80-namespace-ns-tun.network"
+    "80-namespace-ns.link"
+    "80-namespace-ns.network"
+    "80-vm-vt.link"
+    "80-vm-vt.network"
+    "80-wifi-adhoc.network"
+  ];
+
+  mkUpstreamUnitFiles =
+    prefix: systemd:
+    listToAttrs (
+      map (name: {
+        name = "${prefix}systemd/network/${name}";
+        value.source = "${systemd}/lib/systemd/network/${name}";
+      }) upstreamUnits
+    );
+
 in
 
 {
diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index 940192b1ad7f..31cfec33e5ca 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -160,6 +160,15 @@ in
   };
   testScript = ''
     start_all()
+
+    with subtest("All networkd files from systemd are installed"):
+      all_files_in_systemd = node1.succeed("ls -1 /run/current-system/systemd/lib/systemd/network").splitlines()
+      files_in_systemd = [s for s in all_files_in_systemd if not s.endswith(".example")]
+      files_in_etc = node1.succeed("ls -1 /etc/systemd/network").splitlines()
+      print(files_in_systemd)
+      print(files_in_etc)
+      t.assertTrue(set(files_in_systemd).issubset(files_in_etc))
+
     node1.systemctl("start systemd-networkd-wait-online@eth1.service")
     node1.systemctl("start systemd-networkd-wait-online.service")
     node1.wait_for_unit("systemd-networkd-wait-online@eth1.service")
