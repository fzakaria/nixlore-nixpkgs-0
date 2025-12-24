From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-continuwuity: set TimeoutStartSec to account for database migrations
Date: Wed, 24 Dec 2025 07:15:02 +0000
Message-ID: <473790.patch.d6d60e38e486@nixpkgs.nixlore.dev>
In-Reply-To: <473790@nixpkgs.nixlore.dev>
References: <473790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473790/commits/d6d60e38e48691d689bb0e4089b0133370538905
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/continuwuity.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index c76b55ed5a2e..b1aaae05cc39 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -220,6 +220,9 @@ in
         User = cfg.user;
         Group = cfg.group;
 
+        # To avoid timing out during database migrations
+        TimeoutStartSec = "10m";
+
         DevicePolicy = "closed";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
