From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaultwarden: fix build with `dbBackend = "sqlite"`
Date: Fri, 06 Nov 2026 15:30:51 +0000
Message-ID: <584055.patch.401d2f9d6f0c@nixpkgs.nixlore.dev>
In-Reply-To: <584055@nixpkgs.nixlore.dev>
References: <584055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584055/commits/401d2f9d6f0c0e1b6ec602ad08067caa6ad5e2e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vaultwarden/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index f643a728ad51..9506e779fe8c 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optional (dbBackend == "mysql") libmysqlclient
   ++ lib.optional (dbBackend == "postgresql") libpq
-  ++ lib.optional (dbBackend == "sqlite_system") sqlite;
+  ++ lib.optional (dbBackend == "sqlite" || dbBackend == "sqlite_system") sqlite;
 
   buildFeatures = dbBackend;
 
