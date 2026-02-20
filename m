From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: match after condition to requires
Date: Fri, 20 Feb 2026 01:10:54 +0000
Message-ID: <492319.patch.9d90b62cc86a@nixpkgs.nixlore.dev>
In-Reply-To: <492319@nixpkgs.nixlore.dev>
References: <492319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492319/commits/9d90b62cc86a45525247695c2e92919bad422819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 80f70173bb35..4fc141f03d03 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -783,8 +783,8 @@ in
       after = [
         "network.target"
       ]
-      ++ optional usePostgresql "postgresql.target"
-      ++ optional useMysql "mysql.service";
+      ++ optional (cfg.database.createDatabase && usePostgresql) "postgresql.target"
+      ++ optional (cfg.database.createDatabase && useMysql) "mysql.service";
       requires =
         optional (cfg.database.createDatabase && usePostgresql) "postgresql.target"
         ++ optional (cfg.database.createDatabase && useMysql) "mysql.service";
