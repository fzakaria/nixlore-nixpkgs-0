From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.akonadi: override mariadb vulnerabilities
Date: Sun, 21 Jun 2026 16:40:50 +0000
Message-ID: <533963.patch.e4869cadddd2@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963/commits/e4869cadddd2e1b91392c0120d4f3496b3aa8664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 1b84ee1212f0..7be9e4a63b69 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -18,6 +18,14 @@ assert lib.assertOneOf "backend" backend [
   "sqlite"
 ];
 
+let
+  mariadb' = mariadb.overrideAttrs (old: {
+    meta = old.meta // {
+      # Akonadi runs MariaDB under the same user only allowing them socket access
+      knownVulnerabilities = [ ];
+    };
+  });
+in
 mkKdeDerivation {
   pname = "akonadi";
 
@@ -30,7 +38,7 @@ mkKdeDerivation {
     "-DDATABASE_BACKEND=${lib.toUpper backend}"
   ]
   ++ lib.optionals (backend == "mysql") [
-    "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
+    "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb'}/bin"
   ]
   ++ lib.optionals (backend == "postgres") [
     "-DPOSTGRES_PATH=${lib.getBin libpq}/bin"
@@ -46,7 +54,7 @@ mkKdeDerivation {
     accounts-qt
     xz
   ]
-  ++ lib.optionals (backend == "mysql") [ mariadb ]
+  ++ lib.optionals (backend == "mysql") [ mariadb' ]
   ++ lib.optionals (backend == "postgres") [ libpq ]
   ++ lib.optionals (backend == "sqlite") [ sqlite ];
 
@@ -56,7 +64,7 @@ mkKdeDerivation {
     mkdir -p $out/nix-support
   ''
   + lib.optionalString (backend == "mysql") ''
-    echo "${mariadb}" > $out/nix-support/depends
+    echo "${mariadb'}" > $out/nix-support/depends
   ''
   + lib.optionalString (backend == "postgres") ''
     echo "${libpq}" > $out/nix-support/depends
