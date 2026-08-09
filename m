From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/udisks2: test `services.udisks2.mountOnMedia`
Date: Sun, 09 Aug 2026 13:00:54 +0000
Message-ID: <550777.patch.e4a6776255ee@nixpkgs.nixlore.dev>
In-Reply-To: <550777@nixpkgs.nixlore.dev>
References: <550777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550777/commits/e4a6776255eeb244f9b85ff5eb026aef3c714b23
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/udisks2.nix | 90 +++++++++++++++++++++++++----------------
 1 file changed, 56 insertions(+), 34 deletions(-)

diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
index 91ecc8cc3c03..905eb927b8c3 100644
--- a/nixos/tests/udisks2.nix
+++ b/nixos/tests/udisks2.nix
@@ -16,9 +16,8 @@ in
     maintainers = [ ];
   };
 
-  nodes.machine =
-    { ... }:
-    {
+  nodes = {
+    machine = {
       services.udisks2.enable = true;
       imports = [ ./common/user-account.nix ];
 
@@ -29,44 +28,67 @@ in
       '';
     };
 
+    # Seperate vm because it's not possible to reboot into a specialisation with
+    # switch-to-configuration: https://github.com/NixOS/nixpkgs/issues/82851
+    # For one of the test we check if manual changes are overridden during
+    # reboot, therefore it's necessary to reboot into a declarative setup.
+    machineWithMountOnMedia = {
+      services.udisks2.enable = true;
+      services.udisks2.mountOnMedia = true;
+      imports = [ ./common/user-account.nix ];
+
+      security.polkit.extraConfig = ''
+        polkit.addRule(function(action, subject) {
+          if (subject.user == "alice") return "yes";
+        });
+      '';
+    };
+  };
+
   testScript = ''
     import lzma
 
-    machine.systemctl("start udisks2")
-    machine.wait_for_unit("udisks2.service")
-
     with lzma.open(
         "${stick}"
     ) as data, open(machine.state_dir / "usbstick.img", "wb") as stick:
         stick.write(data.read())
 
-    machine.succeed("udisksctl info -b /dev/vda >&2")
-    machine.fail("udisksctl info -b /dev/sda1")
-
-    # Attach a USB stick and wait for it to show up.
-    machine.send_monitor_command(
-        f"drive_add 0 id=stick,if=none,file={stick.name},format=raw"
-    )
-    machine.send_monitor_command("device_add usb-storage,id=stick,drive=stick")
-    machine.wait_until_succeeds("udisksctl info -b /dev/sda1")
-    machine.succeed("udisksctl info -b /dev/sda1 | grep 'IdLabel:.*USBSTICK'")
-
-    # Mount the stick as a non-root user and do some stuff with it.
-    machine.succeed("su - alice -c 'udisksctl info -b /dev/sda1'")
-    machine.succeed("su - alice -c 'udisksctl mount -b /dev/sda1'")
-    machine.succeed(
-        "su - alice -c 'cat /run/media/alice/USBSTICK/test.txt' | grep -q 'Hello World'"
-    )
-    machine.succeed("su - alice -c 'echo foo > /run/media/alice/USBSTICK/bar.txt'")
-
-    # Unmounting the stick should make the mountpoint disappear.
-    machine.succeed("su - alice -c 'udisksctl unmount -b /dev/sda1'")
-    machine.fail("[ -d /run/media/alice/USBSTICK ]")
-
-    # Remove the USB stick.
-    machine.send_monitor_command("device_del stick")
-    machine.wait_until_fails("udisksctl info -b /dev/sda1")
-    machine.fail("[ -e /dev/sda ]")
-  '';
+    def run(machine, mountOnMedia):
+      root_dir = "/media" if mountOnMedia else "/run/media/alice"
+
+      machine.systemctl("start udisks2.service")
+      machine.wait_for_unit("udisks2.service")
+      machine.succeed("udisksctl info -b /dev/vda >&2")
+      machine.fail("udisksctl info -b /dev/sda1")
+
+      with subtest(f"[{root_dir}] Attach a USB stick and wait for it to show up"):
+        machine.send_monitor_command(
+            f"drive_add 0 id=stick,if=none,file={stick.name},format=raw"
+        )
+        machine.send_monitor_command("device_add usb-storage,id=stick,drive=stick")
+        machine.wait_until_succeeds("udisksctl info -b /dev/sda1")
+        machine.succeed("udisksctl info -b /dev/sda1 | grep 'IdLabel:.*USBSTICK'")
 
+      with subtest(f"[{root_dir}] Mount the stick as a non-root user and do some stuff with it"):
+        machine.succeed("su - alice -c 'udisksctl info -b /dev/sda1'")
+        machine.succeed("su - alice -c 'udisksctl mount -b /dev/sda1'")
+        machine.succeed(
+          f"su - alice -c 'cat {root_dir}/USBSTICK/test.txt' | grep -q 'Hello World'"
+        )
+        machine.succeed(f"su - alice -c 'echo foo > {root_dir}/USBSTICK/bar.txt'")
+
+      with subtest(f"[{root_dir}] Unmounting the stick should make the mountpoint disappear"):
+        machine.succeed("su - alice -c 'udisksctl unmount -b /dev/sda1'")
+        machine.fail(f"[ -d {root_dir}/USBSTICK ]")
+
+      with subtest(f"[{root_dir}] Remove the USB stick"):
+        machine.send_monitor_command("device_del stick")
+        machine.wait_until_fails("udisksctl info -b /dev/sda1")
+        machine.fail("[ -e /dev/sda ]")
+
+      machine.shutdown()
+
+    run(machine, False)
+    run(machineWithMountOnMedia, True)
+  '';
 }
