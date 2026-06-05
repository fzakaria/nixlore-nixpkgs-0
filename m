From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixosTests/lvm2: replace direct bootctl call with switch-to-configuration invocation
Date: Fri, 05 Jun 2026 21:44:58 +0000
Message-ID: <528598.patch.ad1aef5382f4@nixpkgs.nixlore.dev>
In-Reply-To: <528598@nixpkgs.nixlore.dev>
References: <528598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528598/commits/ad1aef5382f4558a50fbba38701f280cc54c8107
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 709f14a90c243e36ee34b006b6cf11bf75b55447)
---
 nixos/tests/lvm2/systemd-stage-1.nix | 44 ++++++++++++++++------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/lvm2/systemd-stage-1.nix b/nixos/tests/lvm2/systemd-stage-1.nix
index e85493996220..c6aed70675e2 100644
--- a/nixos/tests/lvm2/systemd-stage-1.nix
+++ b/nixos/tests/lvm2/systemd-stage-1.nix
@@ -116,23 +116,29 @@ in
       };
     };
 
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    # Create a VG for the root
-    ${preparationCode}
-    machine.succeed("mkfs.xfs ${mkXfsFlags} /dev/test_vg/test_lv")
-    machine.succeed("mkdir -p /mnt && mount /dev/test_vg/test_lv /mnt && echo hello > /mnt/test && umount /mnt")
-
-    # Boot from LVM
-    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-lvm.conf")
-    machine.succeed("sync")
-    machine.crash()
-    machine.wait_for_unit("multi-user.target")
-
-    # Ensure we have successfully booted from LVM
-    assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
-    assert "/dev/mapper/test_vg-test_lv on / type xfs" in machine.succeed("mount")
-    assert "hello" in machine.succeed("cat /test")
-    ${extraCheck}
-  '';
+  testScript =
+    { nodes, ... }:
+    let
+      boot-lvm = nodes.machine.specialisation.boot-lvm.configuration.system.build.toplevel;
+    in
+    # python
+    ''
+      machine.wait_for_unit("multi-user.target")
+      # Create a VG for the root
+      ${preparationCode}
+      machine.succeed("mkfs.xfs ${mkXfsFlags} /dev/test_vg/test_lv")
+      machine.succeed("mkdir -p /mnt && mount /dev/test_vg/test_lv /mnt && echo hello > /mnt/test && umount /mnt")
+
+      # Boot from LVM
+      machine.succeed("${boot-lvm}/bin/switch-to-configuration boot")
+      machine.succeed("sync")
+      machine.crash()
+      machine.wait_for_unit("multi-user.target")
+
+      # Ensure we have successfully booted from LVM
+      assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
+      assert "/dev/mapper/test_vg-test_lv on / type xfs" in machine.succeed("mount")
+      assert "hello" in machine.succeed("cat /test")
+      ${extraCheck}
+    '';
 }
