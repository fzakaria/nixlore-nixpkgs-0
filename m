From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/tpm2: use better method for udev trigger
Date: Thu, 04 Sep 2025 21:31:17 +0000
Message-ID: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/0509fb6f9764f44f250496d1636fe8cfcf684028
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index c5660e765f9a..364343f05b60 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -346,12 +346,8 @@ in
 
                 if [ "$oldHash" != "$newHash" ]; then
                   echo "TPM udev rules changed, triggering udev"
-                  for i in $(seq 0 9); do
-                    if [ -e /dev/tpm$i ]; then
-                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpm$i --action=change
-                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpmrm$i --action=change
-                    fi
-                  done
+                  ${config.systemd.package}/bin/udevadm trigger --subsystem-match=tpm --action=change
+                  ${config.systemd.package}/bin/udevadm trigger --subsystem-match=tpmrm --action=change
                   echo "$newHash" > $hashFile
                 else
                   echo "TPM udev rules unchanged, not triggering udev"
