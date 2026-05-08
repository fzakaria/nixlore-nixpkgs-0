From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/zswap: Fix sysfs not setting shrinker_enabled correctly
Date: Fri, 08 May 2026 04:44:38 +0000
Message-ID: <517915.patch.0ebc1bc47fd6@nixpkgs.nixlore.dev>
In-Reply-To: <517915@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915/commits/0ebc1bc47fd66e9624ee848e21c540462fc71362
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/zswap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
index bc5c3d97159a..53d450bae05f 100644
--- a/nixos/modules/system/boot/zswap.nix
+++ b/nixos/modules/system/boot/zswap.nix
@@ -136,7 +136,7 @@ in
       zpool = cfg.zpool;
       max_pool_percent = cfg.maxPoolPercent;
       accept_threshold_percent = cfg.acceptThresholdPercent;
-      shrinker_enabled = true;
+      shrinker_enabled = cfg.shrinkerEnabled;
     };
 
     assertions = [
