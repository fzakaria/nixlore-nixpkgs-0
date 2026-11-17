From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pgadmin4: use NODE_ENV production
Date: Tue, 17 Nov 2026 14:06:56 +0000
Message-ID: <589528.patch.3baeffc9bdec@nixpkgs.nixlore.dev>
In-Reply-To: <589528@nixpkgs.nixlore.dev>
References: <589528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589528/commits/3baeffc9bdec5b665374b472fc701bb6399420f9
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be enabled in production anyway
and fixes https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-5947070962

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit 17e20b84b7344b7afd4fb2fc9a1d3cd4b80353fe)
---
 pkgs/by-name/pg/pgadmin4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index cacae9878a0c..d020f47d4301 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -125,7 +125,7 @@ pythonPackages.buildPythonApplication rec {
       export LD=$CC # https://github.com/imagemin/optipng-bin/issues/108
       yarnBerryConfigHook
     )
-    yarn webpacker
+    NODE_ENV=production yarn webpacker
     cp -r * ../pip-build/pgadmin4
     # save some disk space
     rm -rf ../pip-build/pgadmin4/node_modules
