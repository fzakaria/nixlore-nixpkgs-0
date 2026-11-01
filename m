From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2611: add openssh
Date: Sun, 01 Nov 2026 05:50:30 +0000
Message-ID: <581658.patch.f4165f519a7b@nixpkgs.nixlore.dev>
In-Reply-To: <581658@nixpkgs.nixlore.dev>
References: <581658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581658/commits/f4165f519a7b1cdd9f0ac452c837ebc069122e24
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..498509a72d76 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -591,6 +591,8 @@ The above example can be migrated via the following structured code block:
 
 - The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
 
+- `services.openssh` now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
+
 - `services.esphome` has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
 
 - `services.hostapd` gained [`interfaceName`](#opt-services.hostapd.radios._name_.networks._name_.interfaceName) per network, separating the interface name emitted in the hostapd configuration from the network attribute name. Secondary BSSs on different radios can now share an interface name (for example `mld0`) when configured as links of the same Wi-Fi 7 multi-link device with `settings.mld_ap = true`, which is required for MLO support. It defaults to the attribute name, so existing configurations are unchanged.
