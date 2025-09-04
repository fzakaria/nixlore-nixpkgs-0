From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/tpm2: trigger udev change on tpm devices
Date: Thu, 04 Sep 2025 21:31:09 +0000
Message-ID: <440251.patch.b293d9917a7c@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/b293d9917a7c8f97ad9eca642f26c38a9646fb3c
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package changes udev rules. A device change must be triggered
in order for these changes to be picked up, otherwise services
which depend on the configuration will fail.
---
 nixos/modules/security/tpm2.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 68975b22cf28..a0dfb9534816 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -282,8 +282,57 @@ in
         );
       }
 
+      {
+        systemd.services."tpm2-udev-trigger" =
+          let
+            udevHash =
+              if cfg.applyUdevRules then (builtins.hashString "md5" (udevRules cfg.tssUser cfg.tssGroup)) else "";
+          in
+          {
+            description = "Trigger udev change for TPM devices";
+            wants = [ "systemd-udevd.service" ];
+            after = [
+              "tpm2.target"
+              "systemd-udevd.service"
+            ];
+            wantedBy = [ "multi-user.target" ];
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+              ExecStart = pkgs.writeShellScript "tpm2-udev-trigger.sh" ''
+                stateDir=/var/lib/tpm2-udev-trigger
+                mkdir -p $stateDir
+                newHash=${udevHash}
+                hashFile=$stateDir/hash.txt
+
+                # if file exists, read old hash
+                if [ -f $hashFile ]; then
+                  oldHash=$(cat $hashFile)
+                else
+                  oldHash=""
+                fi
+
+                if [ "$oldHash" != "$newHash" ]; then
+                  echo "TPM udev rules changed, triggering udev"
+                  for i in $(seq 0 9); do
+                    if [ -e /dev/tpm$i ]; then
+                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpm$i --action=change
+                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpmrm$i --action=change
+                    fi
+                  done
+                  echo "$newHash" > $hashFile
+                else
+                  echo "TPM udev rules unchanged, not triggering udev"
+                fi
+              '';
+            };
+          };
+      }
+
       (lib.mkIf cfg.abrmd.enable {
         systemd.services."tpm2-abrmd" = {
+          wants = [ "tpm2-udev-trigger.service" ];
+          after = [ "tpm2-udev-trigger.service" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             Type = "dbus";
