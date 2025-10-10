From: "Curtis Chin Jen Sem" <curtis.chinjensem@scrive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.hpqtypes-extras: run tests with pg hook
Date: Fri, 10 Oct 2025 07:43:47 +0000
Message-ID: <450594.patch.edb051240719@nixpkgs.nixlore.dev>
In-Reply-To: <450594@nixpkgs.nixlore.dev>
References: <450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450594/commits/edb0512407198c09e03c81d74830bdb87af563e5
X-GitHub-Login: crtschin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index afed42ac48a0..55e392f7a724 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -352,6 +352,20 @@ builtins.intersectAttrs super {
   gtksourceview2 = addPkgconfigDepend pkgs.gtk2 super.gtksourceview2;
   gtk-traymanager = addPkgconfigDepend pkgs.gtk3 super.gtk-traymanager;
 
+  hpqtypes-extras = overrideCabal (drv: {
+    preCheck = ''
+      export postgresqlTestUserOptions="LOGIN SUPERUSER"
+      export PGDATABASE=hpqtypes-extras
+    '';
+    testToolDepends = drv.testToolDepends or [ ] ++ [
+      pkgs.postgresql
+      pkgs.postgresqlTestHook
+    ];
+    testTargets = [
+      "hpqtypes-extras-tests"
+      "--test-option=--connection-string=\"host=$PGHOST user=$PGUSER dbname=$PGDATABASE\""
+    ];
+  }) super.hpqtypes-extras;
   hpqtypes = overrideCabal (drv: {
     preCheck = ''
       export postgresqlTestUserOptions="LOGIN SUPERUSER"
