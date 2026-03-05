From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.switchTest: add soft-reboot test
Date: Thu, 05 Mar 2026 13:20:40 +0000
Message-ID: <496888.patch.384d4e051dba@nixpkgs.nixlore.dev>
In-Reply-To: <496888@nixpkgs.nixlore.dev>
References: <496888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496888/commits/384d4e051dba41904ab8a1b29feb33c777847e13
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix |  2 ++
 nixos/tests/switch-test.nix              | 46 ++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5f001e05aa47..f02df50c512c 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1408,6 +1408,8 @@ in
             "version=9p2000.L"
             "msize=${toString cfg.msize}"
             "x-systemd.requires=modprobe@9pnet_virtio.service"
+            # TODO: REMOVE THIS BEFORE MERGING
+            "nofail"
           ]
           ++ lib.optional (tag == "nix-store") "cache=${cfg.nixStore9pCache}";
         };
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 595f069202e3..279c8a71fce9 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -663,6 +663,10 @@ in
             foo = "bar";
             qux = "baz";
           };
+
+          dbusBroker.configuration = {
+            services.dbus.implementation = "broker";
+          };
         };
       };
 
@@ -758,6 +762,30 @@ in
 
       boot_loader_text = "Warning: do not know how to make this configuration bootable; please enable a boot loader."
 
+
+      # TODO: REMOVE THIS BEFORE MERGING
+      with subtest("soft-reboot"):
+          switch_to_specialisation("${machine}", "")
+          # To prove soft-reboot works and is more powerful than switch,
+          # we try to change the dbus implementation, and perform soft-reboot
+          # Initially we have classic dbus instead of broker
+          machine.succeed("systemctl show -p Id dbus.service | grep dbus.service")
+          machine.fail("systemctl show -p Id dbus.service | grep dbus-broker.service")
+          # TODO
+          machine.log(machine.execute("cat /proc/self/mountinfo | grep '/nix/.ro-store'")[1])
+          # Prepare next-system to be dbus-broker
+          out = switch_to_specialisation("${machine}", "dbusBroker", action="boot")
+          assert_contains(out, boot_loader_text)
+          machine.execute("systemctl soft-reboot &")
+          # Reset connection before actual soft-reboot to avoid EOF
+          # polluting output byte stream
+          machine.disconnect()
+          machine.wait_for_unit("multi-user.target")
+          # Should now be dbus-broker
+          machine.log(machine.execute("cat /proc/self/mountinfo | grep '/nix/.ro-store'")[1])
+          machine.succeed("systemctl show -p Id dbus.service | grep dbus-broker.service")
+
+
       with subtest("pre-switch checks"):
           machine.succeed("${stderrRunner} ${otherSystem}/bin/switch-to-configuration check")
           out = switch_to_specialisation("${otherSystem}", "failingCheck", action="check", fail=True)
@@ -1612,5 +1640,23 @@ in
           out = switch_to_specialisation("${machine}", "")
           # Assert switching to a different generation doesn't touch units created by generators
           machine.succeed("systemctl is-active simple-generated.service")
+
+      with subtest("soft-reboot"):
+          switch_to_specialisation("${machine}", "")
+          # To prove soft-reboot works and is more powerful than switch,
+          # we try to change the dbus implementation, and perform soft-reboot
+          # Initially we have classic dbus instead of broker
+          machine.succeed("systemctl show -p Id dbus.service | grep dbus.service")
+          machine.fail("systemctl show -p Id dbus.service | grep dbus-broker.service")
+          # Prepare next-system to be dbus-broker
+          out = switch_to_specialisation("${machine}", "dbusBroker", action="boot")
+          assert_contains(out, boot_loader_text)
+          machine.execute("systemctl soft-reboot &")
+          # Reset connection before actual soft-reboot to avoid EOF
+          # polluting output byte stream
+          machine.disconnect()
+          machine.wait_for_unit("multi-user.target")
+          # Should now be dbus-broker
+          machine.succeed("systemctl show -p Id dbus.service | grep dbus-broker.service")
     '';
 }
