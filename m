From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zram: prevent implicitly disabling negative-sized ZRAM
Date: Fri, 19 Sep 2025 19:44:59 +0000
Message-ID: <444426.patch.af3321b3c2c3@nixpkgs.nixlore.dev>
In-Reply-To: <444426@nixpkgs.nixlore.dev>
References: <444426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444426/commits/af3321b3c2c3eb4f33a18d825ebedd609a1562c7
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent implicitly disabling a negative-sized ZRAM because disabling the
ZRAM should probably always be done by disabling the zrawmSwap.enable
option.

Fixes: cd1b48bc3541 ("nixos: Add zram swap module")
---
 nixos/modules/config/zram.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index c1958d3b47ba..44db5ce9d641 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -49,7 +49,7 @@ in
 
       memoryPercent = lib.mkOption {
         default = 50;
-        type = lib.types.int;
+        type = lib.types.ints.positive;
         description = ''
           Maximum total amount of memory that can be stored in the zram swap devices
           (as a percentage of your total memory). Defaults to 1/2 of your total
