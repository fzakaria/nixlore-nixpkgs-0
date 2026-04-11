From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/lustrate: Test lustration with systemd initrd
Date: Sat, 11 Apr 2026 17:44:07 +0000
Message-ID: <509036.patch.96891bab3c2b@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036/commits/96891bab3c2bf00c630bf141d37bb9235484f804
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/lustrate.nix  | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/lustrate.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5dc1b20b0293..88fb346b04cd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -912,6 +912,7 @@ in
   lomiri-system-settings = runTest ./lomiri-system-settings.nix;
   lorri = handleTest ./lorri/default.nix { };
   luks = runTest ./luks.nix;
+  lustrate = runTest ./lustrate.nix;
   lvm2 = handleTest ./lvm2 { };
   lxc = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./lxc;
   lxd-image-server = runTest ./lxd-image-server.nix;
diff --git a/nixos/tests/lustrate.nix b/nixos/tests/lustrate.nix
new file mode 100644
index 000000000000..7efa3779c8c5
--- /dev/null
+++ b/nixos/tests/lustrate.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "lustrate";
+
+  nodes.machine = {
+    boot.initrd.systemd = {
+      enable = true;
+      lustrate.enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.start(allow_reboot=True)
+
+    # Lustrate if /etc/NIXOS_LUSTRATE exists
+    machine.succeed("touch /foo")
+    machine.succeed("touch /etc/NIXOS_LUSTRATE")
+    machine.reboot()
+    machine.succeed("ls -l /old-root")
+    machine.fail("ls -l /foo")
+
+    # That should have also deleted /etc/NIXOS_LUSTRATE, so don't lustrate again
+    machine.succeed("touch /bar")
+    machine.reboot()
+    machine.succeed("ls -l /bar")
+  '';
+}
