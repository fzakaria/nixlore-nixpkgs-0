From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgadmin4: use NODE_ENV production
Date: Fri, 02 Oct 2026 05:55:45 +0000
Message-ID: <569309.patch.17e20b84b734@nixpkgs.nixlore.dev>
In-Reply-To: <569309@nixpkgs.nixlore.dev>
References: <569309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569309/commits/17e20b84b7344b7afd4fb2fc9a1d3cd4b80353fe
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be enabled in production anyway
and fixes https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-5947070962

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 9aac7b744c55..06364810a948 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -114,7 +114,7 @@ pythonPackages.buildPythonApplication rec {
       export LD=$CC # https://github.com/imagemin/optipng-bin/issues/108
       yarnBerryConfigHook
     )
-    yarn webpacker
+    NODE_ENV=production yarn webpacker
     cp -r * ../pip-build/pgadmin4
     # save some disk space
     rm -rf ../pip-build/pgadmin4/node_modules
