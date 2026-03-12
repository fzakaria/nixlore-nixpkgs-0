From: "John Boyd" <john@coldnoise.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/luksroot: handle YubiKey challenge timeout with retry
Date: Thu, 12 Mar 2026 18:20:49 +0000
Message-ID: <499335.patch.541261effe6b@nixpkgs.nixlore.dev>
In-Reply-To: <499335@nixpkgs.nixlore.dev>
References: <499335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499335/commits/541261effe6bb83f844f420de162177d7cdfc80a
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending how the user has configured their YubiKey, the device may
wait for the user to tap the key before it responds to the challenge.

If the challenge times out (user didn't tap in time), prompt the user
to press Enter to retry rather than silently proceeding with an invalid
response, which would cause all subsequent passphrase attempts to fail.
---
 nixos/modules/system/boot/luksroot.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index c557d431ebd9..724cdd7c9c7c 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -327,7 +327,19 @@ let
             }
 
             challenge="$(echo -n $salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
-            response="$(ykchalresp -${toString dev.yubikey.slot} -x $challenge 2>/dev/null)"
+
+            while true; do
+                echo "Waiting for YubiKey challenge-response. Touch your YubiKey if required..."
+                response="$(ykchalresp -${toString dev.yubikey.slot} -x $challenge 2>/dev/null)"
+                if [ $? -ne 0 ] || [ -z "$response" ]; then
+                    echo "YubiKey challenge timed out."
+                    echo -n "Press Enter to retry..."
+                    read
+                    echo
+                else
+                    break
+                fi
+            done
 
             for try in $(seq 3); do
                 ${optionalString dev.yubikey.twoFactor ''
