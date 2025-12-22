From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: allow passt-based networking
Date: Mon, 22 Dec 2025 11:06:42 +0000
Message-ID: <473249.patch.4c2cdc08df3a@nixpkgs.nixlore.dev>
In-Reply-To: <473249@nixpkgs.nixlore.dev>
References: <473249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473249/commits/4c2cdc08df3a6afd9c64ced1193a9af45ce41be7
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/libvirtd.nix            | 8 +++++++-
 pkgs/by-name/li/libvirt/package.nix | 2 ++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/libvirtd.nix b/nixos/tests/libvirtd.nix
index 8ec9efe4700b..f5af32af0194 100644
--- a/nixos/tests/libvirtd.nix
+++ b/nixos/tests/libvirtd.nix
@@ -59,16 +59,22 @@
         virthost.succeed("virsh vol-create-as zfs_storagepool disk1 25MB")
 
       with subtest("check if nixos install iso boots, network and autostart works"):
+        # The guest runs sshd on port 22. We use passt-based networking to
+        # forward guest port 22 to host port 2222 and `nc -z` to assert that
+        # the host port can only be connected to once the guest is running.
+        virthost.fail("nc -z localhost 2222")
         virthost.succeed(
-          "virt-install -n nixos --osinfo nixos-unstable --memory 1024 --graphics none --disk `find ${nixosInstallISO}/iso -type f | head -n1`,readonly=on --import --noautoconsole --autostart"
+          "virt-install -n nixos --osinfo nixos-unstable --memory 1024 --graphics none --network default --network passt,portForward=2222:22 --disk `find ${nixosInstallISO}/iso -type f | head -n1`,readonly=on --import --noautoconsole --autostart"
         )
         virthost.succeed("virsh domstate nixos | grep running")
         virthost.wait_until_succeeds("ping -c 1 nixos")
+        virthost.succeed("nc -z localhost 2222")
         virthost.succeed("virsh ${virshShutdownCmd} nixos")
         virthost.wait_until_succeeds("virsh domstate nixos | grep 'shut off'")
         virthost.shutdown()
         virthost.wait_for_unit("multi-user.target")
         virthost.wait_until_succeeds("ping -c 1 nixos")
+        virthost.succeed("nc -z localhost 2222")
 
       with subtest("test if hooks are linked and run"):
         virthost.succeed("ls /var/lib/libvirt/hooks/qemu.d/is_working")
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 4db2a2fb9988..0e4bb43f9b7b 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -25,6 +25,7 @@
   nftables,
   ninja,
   openssh,
+  passt,
   perl,
   perlPackages,
   polkit,
@@ -96,6 +97,7 @@ let
       numactl
       numad
       openssh
+      passt
       pmutils
       systemd
     ]
