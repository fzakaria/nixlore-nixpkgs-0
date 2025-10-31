From: "Disguised Pigeon" <rubcessis.unofficial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/swap: Check directory existence before creation
Date: Fri, 31 Oct 2025 20:08:30 +0000
Message-ID: <457346.patch.bc2113e7e589@nixpkgs.nixlore.dev>
In-Reply-To: <457346@nixpkgs.nixlore.dev>
References: <457346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457346/commits/bc2113e7e5895a94b1ff8175a630ddfeb48f1163
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index bd4b9cd0475e..a482a3cb76fe 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -307,6 +307,7 @@ in
                     chattr +C "$DEVICE" 2>/dev/null || true
 
                     echo "Creating swap file using dd and mkswap."
+                    mkdir -p $(dirname $DEVICE)
                     dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
                     ${lib.optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
                   fi
