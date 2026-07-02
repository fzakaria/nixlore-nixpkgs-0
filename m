From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/tests: add cups-v3 test
Date: Thu, 02 Jul 2026 19:21:41 +0000
Message-ID: <537916.patch.51ad9c808e06@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/51ad9c808e0625c59667c4fad70f443402f38869
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cups-v3.nix | 54 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 nixos/tests/cups-v3.nix

diff --git a/nixos/tests/cups-v3.nix b/nixos/tests/cups-v3.nix
new file mode 100644
index 000000000000..9d0c11b81923
--- /dev/null
+++ b/nixos/tests/cups-v3.nix
@@ -0,0 +1,54 @@
+{ pkgs, ... }:
+pkgs.testers.nixosTest {
+  name = "cups-v3-basic";
+
+  nodes.machine = { ... }: {
+    imports = [ ../modules/services/printing/cups-v3.nix ];
+    services.printing.enable = false;
+    services.cups-v3 = {
+      enable = true;
+      localMode = "system";
+      logLevel = "debug";
+      sharing.enable = false;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("cups-local.service")
+    machine.wait_for_file("/run/cups3/cups.sock")
+
+    # Legacy socket must be absent (services.printing.enable = false)
+    machine.fail("test -S /run/cups/cups.sock")
+
+    # Directories provisioned correctly
+    machine.succeed("test -d /etc/cups3")
+    machine.succeed("test -d /var/lib/cups3")
+    machine.succeed("stat -c '%U' /var/lib/cups3 | grep -qx cups3")
+    machine.succeed("stat -c '%a' /run/cups3 | grep -qx '755'")
+
+    # Service identity
+    machine.succeed(
+        "systemctl show cups-local.service --property=User "
+        "| grep -qx 'User=cups3'"
+    )
+
+    # Binaries on PATH
+    for b in ["lp", "lpstat", "cancel", "cupslocald"]:
+        machine.succeed(f"command -v {b}")
+
+    # No legacy CUPS running
+    machine.fail("systemctl is-active cups.service")
+
+    # ipp-usb
+    machine.succeed(
+        "systemctl show ipp-usb.service --property=LoadState "
+        "| grep -qx 'LoadState=loaded'"
+    )
+    machine.fail("systemctl is-active ipp-usb.service")
+    machine.succeed("test -e /etc/udev/rules.d/71-ipp-usb.rules")
+
+    # Scanning support (services.cups-v3.ipp-usb.scanning, default true)
+    machine.succeed("command -v scanimage")
+  '';
+}
