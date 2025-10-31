From: "Disguised Pigeon" <rubcessis.unofficial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/swap: Fix shellcheck issues
Date: Fri, 31 Oct 2025 20:08:31 +0000
Message-ID: <457346.patch.feee5345272b@nixpkgs.nixlore.dev>
In-Reply-To: <457346@nixpkgs.nixlore.dev>
References: <457346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457346/commits/feee5345272bb3088c3b4281975e5de43ea26b37
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index a482a3cb76fe..496ccb21e7c6 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -297,7 +297,7 @@ in
               ${lib.optionalString (sw.size != null) ''
                 currentSize=$(( $(stat -c "%s" "$DEVICE" 2>/dev/null || echo 0) / 1024 / 1024 ))
                 if [[ ! -b "$DEVICE" && "${toString sw.size}" != "$currentSize" ]]; then
-                  if [[ $(stat -f -c %T $(dirname "$DEVICE")) == "btrfs" ]]; then
+                  if [[ $(stat -f -c %T "$(dirname "$DEVICE")") == "btrfs" ]]; then
                     # Use btrfs mkswapfile to speed up the creation of swapfile.
                     rm -f "$DEVICE"
                     btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "$DEVICE"
@@ -307,9 +307,9 @@ in
                     chattr +C "$DEVICE" 2>/dev/null || true
 
                     echo "Creating swap file using dd and mkswap."
-                    mkdir -p $(dirname $DEVICE)
+                    mkdir -p "$(dirname "$DEVICE")"
                     dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
-                    ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
+                    ${lib.optionalString (!sw.randomEncryption.enable) "mkswap \"${sw.realDevice}\""}
                   fi
                 fi
               ''}
