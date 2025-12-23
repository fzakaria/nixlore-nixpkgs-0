From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/facter: add documentation for nixos-facter
Date: Tue, 23 Dec 2025 14:55:34 +0000
Message-ID: <473594.patch.f45d3d9b0a2a@nixpkgs.nixlore.dev>
In-Reply-To: <473594@nixpkgs.nixlore.dev>
References: <473594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473594/commits/f45d3d9b0a2ae758693dc7b501698decf2fd3f75
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json           | 24 ++++++
 nixos/modules/hardware/facter/default.nix |  1 +
 nixos/modules/hardware/facter/facter.md   | 95 +++++++++++++++++++++++
 3 files changed, 120 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/facter.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 654debde8da7..e7c377b5d00e 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,28 @@
 {
+  "module-hardware-facter": [
+    "index.html#module-hardware-facter"
+  ],
+  "module-hardware-facter-debugging": [
+    "index.html#module-hardware-facter-debugging"
+  ],
+  "module-hardware-facter-debugging-nix-diff": [
+    "index.html#module-hardware-facter-debugging-nix-diff"
+  ],
+  "module-hardware-facter-debugging-nvd": [
+    "index.html#module-hardware-facter-debugging-nvd"
+  ],
+  "module-hardware-facter-features": [
+    "index.html#module-hardware-facter-features"
+  ],
+  "module-hardware-facter-generating": [
+    "index.html#module-hardware-facter-generating"
+  ],
+  "module-hardware-facter-options": [
+    "index.html#module-hardware-facter-options"
+  ],
+  "module-hardware-facter-usage": [
+    "index.html#module-hardware-facter-usage"
+  ],
   "module-security-tpm2": [
     "index.html#module-security-tpm2"
   ],
diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index 71720a0e0647..91bb328c508b 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -19,6 +19,7 @@
     ./virtualisation.nix
   ];
 
+  meta.doc = ./facter.md;
   meta.maintainers = with lib.maintainers; [ mic92 ];
 
   options.hardware.facter = with lib; {
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
new file mode 100644
index 000000000000..fac440d64970
--- /dev/null
+++ b/nixos/modules/hardware/facter/facter.md
@@ -0,0 +1,95 @@
+# NixOS Facter {#module-hardware-facter}
+
+*Source:* {file}`modules/hardware/facter`
+
+*Upstream documentation:* <https://nix-community.github.io/nixos-facter/>
+
+NixOS Facter provides automatic hardware detection and configuration for NixOS systems.
+It generates a machine-readable JSON report capturing detailed hardware information,
+which NixOS modules then use to automatically configure appropriate drivers, kernel modules,
+and system settings.
+
+## Generating a Hardware Report {#module-hardware-facter-generating}
+
+To generate a hardware report, run the following command as root on the target machine:
+
+```console
+$ sudo nix-shell -p nixos-facter --run 'nixos-facter -o facter.json'
+```
+
+This scans your system and produces a JSON report containing:
+
+- System architecture
+- Virtualization environment (if any)
+- Hardware details (CPU, GPU, network controllers, disks, etc.)
+- SMBIOS/DMI information
+
+## Using the Report {#module-hardware-facter-usage}
+
+Add the generated report to your NixOS configuration:
+
+```nix
+{
+  hardware.facter.reportPath = ./facter.json;
+}
+```
+
+Alternatively, you can inline the report directly:
+
+```nix
+{
+  hardware.facter.report = builtins.fromJSON (builtins.readFile ./facter.json);
+}
+```
+
+## What Gets Configured {#module-hardware-facter-features}
+
+Based on the hardware report, NixOS Facter automatically configures:
+
+- **System**: Sets [](#opt-nixpkgs.hostPlatform) based on detected architecture
+- **Firmware**: Enables [](#opt-hardware.enableRedistributableFirmware) and CPU microcode updates on bare-metal
+- **Boot**: Configures UEFI support and loads initrd modules for storage controllers, disks, and input devices
+- **Virtualization**: Detects VMs (QEMU/KVM, VirtualBox, Hyper-V, Parallels) and enables appropriate guest support
+- **Graphics**: Enables [](#opt-hardware.graphics.enable) and loads GPU kernel modules
+- **Networking**: Configures DHCP on detected interfaces and enables WiFi firmware
+- **Bluetooth**: Enables [](#opt-hardware.bluetooth.enable) when hardware is detected
+- **Fingerprint**: Enables [](#opt-services.fprintd.enable) for supported readers
+- **Cameras**: Enables [](#opt-hardware.ipu6.enable) for Intel IPU6 webcams
+
+## Debugging {#module-hardware-facter-debugging}
+
+To understand what changes NixOS Facter makes to your system closure, use the built-in debugging tools:
+
+### nvd diff {#module-hardware-facter-debugging-nvd}
+
+Shows packages added and removed by enabling facter.
+
+With flakes:
+```console
+$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nvd
+```
+
+Without flakes:
+```console
+$ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nvd -I nixos-config=./configuration.nix
+$ ./result/bin/facter-nvd-diff
+```
+
+### nix-diff {#module-hardware-facter-debugging-nix-diff}
+
+Shows detailed derivation differences.
+
+With flakes:
+```console
+$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
+```
+
+Without flakes:
+```console
+$ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nix-diff -I nixos-config=./configuration.nix
+$ ./result/bin/facter-nix-diff
+```
+
+## Options {#module-hardware-facter-options}
+
+A complete list of options for the facter module may be found [here](#opt-hardware.facter.report).
