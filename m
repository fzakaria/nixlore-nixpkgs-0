From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/influxdb: use mkEnableOption
Date: Mon, 26 Jan 2026 21:23:29 +0000
Message-ID: <484156.patch.138743af11f2@nixpkgs.nixlore.dev>
In-Reply-To: <484156@nixpkgs.nixlore.dev>
References: <484156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484156/commits/138743af11f2a45e790d2d4dd348c0b2ba8331c5
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index 045eb4d95d1d..bb07dd16bb58 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -17,11 +17,7 @@ in
 
     services.influxdb = {
 
-      enable = lib.mkOption {
-        default = false;
-        description = "Whether to enable the influxdb server";
-        type = lib.types.bool;
-      };
+      enable = lib.mkEnableOption "the influxdb server";
 
       package = lib.mkPackageOption pkgs "influxdb" { };
 
