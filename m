From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: Fix less in systemd stage 1
Date: Sun, 19 Apr 2026 05:52:08 +0000
Message-ID: <511313.patch.cbfa8722a979@nixpkgs.nixlore.dev>
In-Reply-To: <511313@nixpkgs.nixlore.dev>
References: <511313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511313/commits/cbfa8722a97915e6019346a28ee2cf3ed7790ef8
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `less` 691, we get `terminals database is inaccessible` in
initrd. This is a problem because ordinary systemd commands like
systemctl and journalctl often try to use the pager.

Bisected to: https://github.com/gwsw/less/commit/7bf5441da53139e834024cd4157915f4ebc0ee9e

Fedora only adds these few terminfos to their initramfs, see dracut:
https://github.com/dracutdevs/dracut/blob/5d2bda46f4e75e85445ee4d3bd3f68bf966287b9/modules.d/95terminfo/module-setup.sh#L12
---
 nixos/modules/config/terminfo.nix       | 11 +++++++++++
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/systemd-initrd-terminfo.nix | 22 ++++++++++++++++++++++
 3 files changed, 34 insertions(+)
 create mode 100644 nixos/tests/systemd-initrd-terminfo.nix

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 66a9d691c6b7..43bb633a1064 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -66,6 +66,17 @@
       source = "${config.system.path}/share/terminfo";
     };
 
+    boot.initrd.systemd.contents = lib.listToAttrs (
+      lib.map
+        (ti: lib.nameValuePair "/etc/terminfo/${ti}" { source = "${pkgs.ncurses}/share/terminfo/${ti}"; })
+        [
+          "l/linux"
+          "v/vt100"
+          "v/vt102"
+          "v/vt220"
+        ]
+    );
+
     environment.profileRelativeSessionVariables = {
       TERMINFO_DIRS = [ "/share/terminfo" ];
     };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b9a72c322a43..7bf9f40d9738 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1560,6 +1560,7 @@ in
   };
   systemd-initrd-simple = runTest ./systemd-initrd-simple.nix;
   systemd-initrd-swraid = runTest ./systemd-initrd-swraid.nix;
+  systemd-initrd-terminfo = runTest ./systemd-initrd-terminfo.nix;
   systemd-initrd-vconsole = runTest ./systemd-initrd-vconsole.nix;
   systemd-initrd-vlan = runTest ./systemd-initrd-vlan.nix;
   systemd-journal = runTest ./systemd-journal.nix;
diff --git a/nixos/tests/systemd-initrd-terminfo.nix b/nixos/tests/systemd-initrd-terminfo.nix
new file mode 100644
index 000000000000..24870eaf428a
--- /dev/null
+++ b/nixos/tests/systemd-initrd-terminfo.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  name = "systemd-initrd-terminfo";
+
+  meta.maintainers = [ lib.maintainers.elvishjerricco ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      boot.initrd.systemd = {
+        enable = true;
+        extraBin.script = "${config.boot.initrd.systemd.package.util-linux}/bin/script";
+      };
+      testing.initrdBackdoor = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("initrd.target")
+    rc, out = machine.execute("echo q | script -q -e -c 'yes | less' /dev/null")
+    assert "terminals database is inaccessible" not in out
+  '';
+}
