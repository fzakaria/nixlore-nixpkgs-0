From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zram: zramSwap.memoryPercent fix description
Date: Tue, 26 Aug 2025 20:38:21 +0000
Message-ID: <437262.patch.c2ecb970df59@nixpkgs.nixlore.dev>
In-Reply-To: <437262@nixpkgs.nixlore.dev>
References: <437262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437262/commits/c2ecb970df59abf6be254caa137ca951527369bb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index 44db5ce9d641..15f626c3f09c 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -63,7 +63,8 @@ in
         type = with lib.types; nullOr int;
         description = ''
           Maximum total amount of memory (in bytes) that can be stored in the zram
-          swap devices.
+          swap devices. If set, the smaller one of this option and memoryPercent would
+          be used.
           This doesn't define how much memory will be used by the zram swap devices.
         '';
       };
