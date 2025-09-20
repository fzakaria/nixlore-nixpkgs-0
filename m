From: "Brieuc Dubois" <git@bhasher.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: Add valkey as an alternative example
Date: Sat, 20 Sep 2025 08:33:50 +0000
Message-ID: <444567.patch.4a40357552c8@nixpkgs.nixlore.dev>
In-Reply-To: <444567@nixpkgs.nixlore.dev>
References: <444567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444567/commits/4a40357552c83c1ba0e2cbb5b0ed7d6156fd5651
X-GitHub-Login: BhasherBEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 25b9a34a1d5e..244cf67c8678 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -139,7 +139,12 @@ in
   options = {
 
     services.redis = {
-      package = lib.mkPackageOption pkgs "redis" { };
+      package = lib.mkOption {
+        types = lib.types.packages;
+        default = pkgs.redis;
+        example = lib.literralExpression "pkgs.valkey";
+        description = "The redis package to use.";
+      };
 
       vmOverCommit =
         lib.mkEnableOption ''
