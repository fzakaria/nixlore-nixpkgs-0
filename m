From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zswap: Allow enabling zswap with just swapspace swap
Date: Thu, 07 May 2026 10:06:51 +0000
Message-ID: <517619.patch.d535bb334a75@nixpkgs.nixlore.dev>
In-Reply-To: <517619@nixpkgs.nixlore.dev>
References: <517619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517619/commits/d535bb334a75ac47669e20a7e47ce00dc629a392
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/zswap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
index bc5c3d97159a..f0d45e0217d7 100644
--- a/nixos/modules/system/boot/zswap.nix
+++ b/nixos/modules/system/boot/zswap.nix
@@ -154,7 +154,7 @@ in
         '';
       }
       {
-        assertion = config.swapDevices != [ ];
+        assertion = config.swapDevices != [ ] || config.services.swapspace.enable;
         message = ''
           Zswap requires at least one physical swap device to function as a backing store.
 
