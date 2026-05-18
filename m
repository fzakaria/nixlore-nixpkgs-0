From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/swap: resolve shellcheck warnings
Date: Mon, 18 May 2026 22:01:09 +0000
Message-ID: <521734.patch.569a06414af5@nixpkgs.nixlore.dev>
In-Reply-To: <521734@nixpkgs.nixlore.dev>
References: <521734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521734/commits/569a06414af58014404a52f39b727ebb5ba24d69
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And enable `enableStrictShellChecks` to ensure it stays that way.

(cherry picked from commit 0fc9a4dc8028561d245abedfee6ffd28293724c2)
---
 nixos/modules/config/swap.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index fd26c09a19b2..471229c13a18 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -297,7 +297,7 @@ in
               ${lib.optionalString (sw.size != null) ''
                 currentSize=$(( $(stat -c "%s" "$DEVICE" 2>/dev/null || echo 0) / 1024 / 1024 ))
                 if [[ ! -b "$DEVICE" && "${toString sw.size}" != "$currentSize" ]]; then
-                  if [[ $(stat -f -c %T "$(dirname "$DEVICE")") == "btrfs" ]]; then
+                  if [[ "$(stat -f -c %T "$(dirname "$DEVICE")")" == "btrfs" ]]; then
                     # Use btrfs mkswapfile to speed up the creation of swapfile.
                     rm -f "$DEVICE"
                     btrfs filesystem mkswapfile --size "${toString sw.size}M" --uuid clear "$DEVICE"
@@ -330,6 +330,7 @@ in
                 mkswap ${sw.realDevice}
               ''}
             '';
+            enableStrictShellChecks = true;
 
             unitConfig.RequiresMountsFor = [ "${dirOf sw.device}" ];
             unitConfig.DefaultDependencies = false; # needed to prevent a cycle
