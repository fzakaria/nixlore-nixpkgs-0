From: "Conall Keane" <github@konall.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allow for single-node CockroachDB clusters
Date: Fri, 05 Sep 2025 17:42:29 +0000
Message-ID: <440479.patch.108905a1ab0c@nixpkgs.nixlore.dev>
In-Reply-To: <440479@nixpkgs.nixlore.dev>
References: <440479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440479/commits/108905a1ab0c62e0d6410bce6e7aba46069b8b07
X-GitHub-Login: konall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cockroachdb.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
index f581d7f6d505..3e837aa73022 100644
--- a/nixos/modules/services/databases/cockroachdb.nix
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -13,7 +13,7 @@ let
     [
       # Basic startup
       "${crdb}/bin/cockroach"
-      "start"
+      (if cfg.singleNode then "start-single-node" else "start")
       "--logtostderr"
       "--store=/var/lib/cockroachdb"
 
@@ -149,6 +149,12 @@ in
         '';
       };
 
+      singleNode = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Run a single-node cluster.";
+      };
+
       package = lib.mkPackageOption pkgs "cockroachdb" {
         extraDescription = ''
           This would primarily be useful to enable Enterprise Edition features
