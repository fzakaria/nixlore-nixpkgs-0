From: "Raj" <28287009+raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.mysql: Set default data directory for MySQL at option default
Date: Wed, 26 Nov 2025 18:59:09 +0000
Message-ID: <465331.patch.fbb539598492@nixpkgs.nixlore.dev>
In-Reply-To: <465331@nixpkgs.nixlore.dev>
References: <465331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465331/commits/fbb539598492f6178177624b6f68a464c6180e0a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set the default at option definition to not overlook where the default is set.

(cherry picked from commit b80c547be836f80040791c6a8a269ea7c6226235)
---
 nixos/modules/services/databases/mysql.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 3d65823c73d8..176c3fd4548c 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -111,6 +111,9 @@ in
 
       dataDir = lib.mkOption {
         type = lib.types.path;
+        default = (
+          if lib.versionAtLeast config.system.stateVersion "17.09" then "/var/lib/mysql" else "/var/mysql"
+        );
         example = "/var/lib/mysql";
         description = ''
           The data directory for MySQL.
@@ -430,10 +433,6 @@ in
       }
     ];
 
-    services.mysql.dataDir = lib.mkDefault (
-      if lib.versionAtLeast config.system.stateVersion "17.09" then "/var/lib/mysql" else "/var/mysql"
-    );
-
     services.mysql.settings.mysqld = lib.mkMerge [
       {
         datadir = cfg.dataDir;
