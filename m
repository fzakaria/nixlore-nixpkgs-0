From: "John Boyd" <john@coldnoise.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/luksroot: add inline salt option for Yubikey LUKS
Date: Thu, 12 Mar 2026 18:20:48 +0000
Message-ID: <499335.patch.5834a5c3c637@nixpkgs.nixlore.dev>
In-Reply-To: <499335@nixpkgs.nixlore.dev>
References: <499335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499335/commits/5834a5c3c637922a03721823807ddc22392502b3
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `boot.initrd.luks.devices.<name>.yubikey.salt` option to embed the
salt directly in configuration.nix rather than storing it on a separate
filesystem.

This addresses the issue where vfat corruption on the EFI partition
could corrupt the salt file and brick the system.

When `salt` is set:
- Salt is baked into the initramfs at build time
- No external storage mount needed during boot
- `storage.*` options are ignored

When `salt` is null (default):
- Existing behavior preserved (mount storage, read salt file)
- Backwards compatible with existing configurations

New options:
- boot.initrd.luks.devices.<name>.yubikey.salt
- boot.initrd.luks.devices.<name>.yubikey.iterations
---
 .../manual/release-notes/rl-2605.section.md   | 16 ++++++
 nixos/modules/system/boot/luksroot.nix        | 53 ++++++++++++++++---
 2 files changed, 61 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 45514e9e94b7..29fff3ff64ec 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -232,6 +232,22 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
   can equally observe the next) and caused serious issues including race conditions during key changes
   and incompatibility with backup YubiKeys.
 
+- Adds `boot.initrd.luks.devices.<name>.yubikey.salt` option to embed the
+  luksroot salt directly in configuration.nix rather than storing it on a
+  separate filesystem. This addresses the issue where vfat corruption on the EFI
+  partition could corrupt the sat file and brick the system.
+
+  **Existing setups will continue to work without changes.** The module still reads the salt and
+  iteration count from the storage device if `yubikey.salt` is not configured.
+
+  To migrate an existing setup to inline salt (optional), read your current values and add them
+  to your configuration:
+  ```shell
+  # Read current values (adjust paths to match your yubikey.storage settings)
+  cat /crypt-storage/default/salt
+  cat /crypt-storage/default/iterations
+  ```
+
 - [`services.grafana.settings.security.secret_key`](#opt-services.grafana.settings.security.secret_key) doesn't have a
   default value anymore. Please generate your own key or hard-code the old one ("SW2YcwTIb9zpOOhoPsMm") explicitly.
   See the [upstream docs](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key) and
diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 8d4c08648888..c557d431ebd9 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -308,11 +308,24 @@ let
             local k_luks
             local opened
 
-            mount -t ${dev.yubikey.storage.fsType} ${dev.yubikey.storage.device} /crypt-storage || \
-              die "Failed to mount YubiKey salt storage device"
+            ${
+              if dev.yubikey.salt != null then
+                ''
+                  # Inline salt mode - salt is embedded in initramfs
+                  salt="${dev.yubikey.salt}"
+                  iterations="${toString dev.yubikey.iterations}"
+                ''
+              else
+                ''
+                  # Storage mode - mount and read salt from external device
+                  mount -t ${dev.yubikey.storage.fsType} ${dev.yubikey.storage.device} /crypt-storage || \
+                    die "Failed to mount YubiKey salt storage device"
+
+                  salt="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 1p | tr -d '\n')"
+                  iterations="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 2p | tr -d '\n')"
+                ''
+            }
 
-            salt="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 1p | tr -d '\n')"
-            iterations="$(cat /crypt-storage${dev.yubikey.storage.path} | sed -n 2p | tr -d '\n')"
             challenge="$(echo -n $salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
             response="$(ykchalresp -${toString dev.yubikey.slot} -x $challenge 2>/dev/null)"
 
@@ -376,7 +389,9 @@ let
 
             [ "$opened" == false ] && die "Maximum authentication errors reached"
 
-            umount /crypt-storage
+            ${optionalString (dev.yubikey.salt == null) ''
+              umount /crypt-storage
+            ''}
         }
 
         open_with_hardware() {
@@ -903,10 +918,32 @@ in
                           description = "Deprecated: Salt rotation has been removed.";
                         };
 
-                        /*
-                          TODO: Add to the documentation of the current module:
+                        salt = mkOption {
+                          default = null;
+                          type = types.nullOr types.str;
+                          example = "1a2b3c4d...";
+                          description = ''
+                            Static salt (hex string) for YubiKey challenge-response.
+                            If set, the salt is embedded in the initramfs and the
+                            `storage` options are ignored.
+
+                            Generate with: `dd if=/dev/random bs=1 count=16 | od -An -vtx1 | tr -d ' \n'`
+                          '';
+                        };
 
-                          Options related to the storing the salt.
+                        iterations = mkOption {
+                          default = 1000000;
+                          type = types.int;
+                          description = ''
+                            PBKDF2 iteration count for key derivation.
+                            Only used when `salt` is set (inline mode).
+                            When using storage mode, iterations are read from the salt file.
+                          '';
+                        };
+
+                        /*
+                          Options related to the storing the salt on external storage.
+                          These are ignored when `salt` is set.
                         */
                         storage = {
                           device = mkOption {
