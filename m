From: "John Boyd" <john@coldnoise.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/luksroot: remove Yubikey salt rotation
Date: Thu, 12 Mar 2026 18:20:47 +0000
Message-ID: <499335.patch.c5da2c848b87@nixpkgs.nixlore.dev>
In-Reply-To: <499335@nixpkgs.nixlore.dev>
References: <499335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499335/commits/c5da2c848b8754bb32757a653b2fc753ba3d093c
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Salt rotation was introduced in 8e74e1fdedba to mitigate risk of
compromise by a malicious observer/logger on USB. The idea was that by
regenerating the salt (and consequently the LUKS key) after each
successful boot, a previously captured challenge-response exchange would
be rendered useless, since the challenge for the next boot would be
derived from a new salt. However, this design is flawed for a few
reasons.

First, the premise is flawed: a malicious observer who is able to view
the first challenge/response will be equally able to observe the second.
So, in that scenario, the newly generated salt & corresponding LUKS key
are compromised to the same extent as the old ones. Rotating the salt
accomplishes nothing.

Additionally, this design has a few significant drawbacks:
1. Data loss race condition - if the system crashes between luksChangeKey
   and writing the new salt, the system becomes unrecoverable
2. Makes backup Yubikeys impossible - using either key invalidates the
   other since the salt changes

This commit removes the rotation logic while preserving basic Yubikey
challenge-response authentication. The salt file is now static and can
be shared across multiple enrolled Yubikeys.

Removed options:
- boot.initrd.luks.devices.<name>.yubikey.saltLength
- boot.initrd.luks.devices.<name>.yubikey.iterationStep
---
 .../manual/release-notes/rl-2605.section.md   |  5 +
 nixos/modules/system/boot/luksroot.nix        | 94 +++++++------------
 2 files changed, 40 insertions(+), 59 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index a652c7a3657c..45514e9e94b7 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -227,6 +227,11 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 
 - `services.oauth2-proxy.clientSecret` and `services.oauth2-proxy.cookie.secret` have been replaced with `services.oauth2-proxy.clientSecretFile` and `services.oauth2-proxy.cookie.secretFile` respectively. This was done to ensure secrets don't get made world-readable.
 
+- The YubiKey LUKS salt rotation feature has been removed from `boot.initrd.luks.devices.<name>.yubikey`.
+  The rotation mechanism was fundamentally flawed (an attacker who can observe one challenge-response
+  can equally observe the next) and caused serious issues including race conditions during key changes
+  and incompatibility with backup YubiKeys.
+
 - [`services.grafana.settings.security.secret_key`](#opt-services.grafana.settings.security.secret_key) doesn't have a
   default value anymore. Please generate your own key or hard-code the old one ("SW2YcwTIb9zpOOhoPsMm") explicitly.
   See the [upstream docs](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key) and
diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index a533680a6539..8d4c08648888 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -159,9 +159,6 @@ let
         + optionalString dev.allowDiscards " --allow-discards"
         + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
         + optionalString (dev.header != null) " --header=${dev.header}";
-      cschange = "cryptsetup luksChangeKey ${dev.device} ${
-        optionalString (dev.header != null) "--header=${dev.header}"
-      }";
       fido2luksCredentials =
         dev.fido2.credentials ++ optional (dev.fido2.credential != null) dev.fido2.credential;
     in
@@ -310,11 +307,6 @@ let
             local response
             local k_luks
             local opened
-            local new_salt
-            local new_iterations
-            local new_challenge
-            local new_response
-            local new_k_luks
 
             mount -t ${dev.yubikey.storage.fsType} ${dev.yubikey.storage.device} /crypt-storage || \
               die "Failed to mount YubiKey salt storage device"
@@ -384,45 +376,6 @@ let
 
             [ "$opened" == false ] && die "Maximum authentication errors reached"
 
-            echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
-            for i in $(seq ${toString dev.yubikey.saltLength}); do
-                byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
-                new_salt="$new_salt$byte";
-                echo -n .
-            done;
-            echo "ok"
-
-            new_iterations="$iterations"
-            ${optionalString (dev.yubikey.iterationStep > 0) ''
-              new_iterations="$(($new_iterations + ${toString dev.yubikey.iterationStep}))"
-            ''}
-
-            new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
-
-            new_response="$(ykchalresp -${toString dev.yubikey.slot} -x $new_challenge 2>/dev/null)"
-
-            if [ -z "$new_response" ]; then
-                echo "Warning: Unable to generate new challenge response, current challenge persists!"
-                umount /crypt-storage
-                return
-            fi
-
-            if [ -n "$k_user" ]; then
-                echo -n $k_user
-            else
-                echo
-            fi | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response > /crypt-ramfs/new_key
-
-            echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
-
-            if [ $? == 0 ]; then
-                echo -ne "$new_salt\n$new_iterations" > /crypt-storage${dev.yubikey.storage.path}
-                sync /crypt-storage${dev.yubikey.storage.path}
-            else
-                echo "Warning: Could not update LUKS key, current challenge persists!"
-            fi
-
-            rm -f /crypt-ramfs/new_key
             umount /crypt-storage
         }
 
@@ -923,30 +876,33 @@ in
                           description = "Which slot on the YubiKey to challenge.";
                         };
 
-                        saltLength = mkOption {
-                          default = 16;
-                          type = types.int;
-                          description = "Length of the new salt in byte (64 is the effective maximum).";
-                        };
-
                         keyLength = mkOption {
                           default = 64;
                           type = types.int;
                           description = "Length of the LUKS slot key derived with PBKDF2 in byte.";
                         };
 
-                        iterationStep = mkOption {
-                          default = 0;
-                          type = types.int;
-                          description = "How much the iteration count for PBKDF2 is increased at each successful authentication.";
-                        };
-
                         gracePeriod = mkOption {
                           default = 10;
                           type = types.int;
                           description = "Time in seconds to wait for the YubiKey.";
                         };
 
+                        # Deprecated options - kept for clear error messages
+                        saltLength = mkOption {
+                          default = null;
+                          type = types.nullOr types.int;
+                          visible = false;
+                          description = "Deprecated: Salt rotation has been removed.";
+                        };
+
+                        iterationStep = mkOption {
+                          default = null;
+                          type = types.nullOr types.int;
+                          visible = false;
+                          description = "Deprecated: Salt rotation has been removed.";
+                        };
+
                         /*
                           TODO: Add to the documentation of the current module:
 
@@ -1128,6 +1084,26 @@ in
         assertion = config.boot.initrd.systemd.enable -> !luks.yubikeySupport;
         message = systemdStage1HardwareKeyAssertionMessage "boot.initrd.luks.yubikeySupport";
       }
+      {
+        assertion = all (dev: dev.yubikey == null || dev.yubikey.saltLength == null) (
+          attrValues luks.devices
+        );
+        message = ''
+          boot.initrd.luks.devices.<name>.yubikey.saltLength has been removed.
+          Salt rotation was removed because it was fundamentally flawed and caused
+          issues with backup YubiKeys. Please use a static salt with yubikey.salt instead.
+        '';
+      }
+      {
+        assertion = all (dev: dev.yubikey == null || dev.yubikey.iterationStep == null) (
+          attrValues luks.devices
+        );
+        message = ''
+          boot.initrd.luks.devices.<name>.yubikey.iterationStep has been removed.
+          Salt rotation was removed because it was fundamentally flawed and caused
+          issues with backup YubiKeys. Please use a static iteration count with yubikey.iterations instead.
+        '';
+      }
     ];
 
     # actually, sbp2 driver is the one enabling the DMA attack, but this needs to be tested
