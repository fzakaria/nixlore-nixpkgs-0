From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/linkwarden: depend on postgresql.target instead of .service
Date: Fri, 27 Mar 2026 00:55:14 +0000
Message-ID: <503909.patch.30703173b2c5@nixpkgs.nixlore.dev>
In-Reply-To: <503909@nixpkgs.nixlore.dev>
References: <503909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503909/commits/30703173b2c558717cc64360b7eddd213acb12af
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on postgresql.service only ensures the database is at least in
read-only mode, while postgresql.target ensures read-write operation.
---
 nixos/modules/services/web-apps/linkwarden.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index a7aa3cb1ee0b..d485c4926017 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -240,11 +240,11 @@ in
       requires = [
         "network-online.target"
       ]
-      ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
       after = [
         "network-online.target"
       ]
-      ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
       wantedBy = [ "multi-user.target" ];
       environment = cfg.environment // {
         # Required, otherwise chrome dumps core
@@ -262,12 +262,12 @@ in
         "network-online.target"
         "linkwarden.service"
       ]
-      ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
       after = [
         "network-online.target"
         "linkwarden.service"
       ]
-      ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
       wantedBy = [ "multi-user.target" ];
       environment = cfg.environment // {
         # Required, otherwise chrome dumps core
