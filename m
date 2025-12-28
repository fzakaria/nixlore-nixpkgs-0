From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-continuwuity: set TimeoutStartSec to account for database migrations
Date: Sun, 28 Dec 2025 18:06:24 +0000
Message-ID: <474852.patch.4cc92c873940@nixpkgs.nixlore.dev>
In-Reply-To: <474852@nixpkgs.nixlore.dev>
References: <474852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474852/commits/4cc92c873940ab30accb8140b813790ccea08b2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6d60e38e48691d689bb0e4089b0133370538905)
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
