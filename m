From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.postgresql-simple-migration: refactor override
Date: Fri, 26 Sep 2025 11:32:56 +0000
Message-ID: <446323.patch.4f6aac77220b@nixpkgs.nixlore.dev>
In-Reply-To: <446323@nixpkgs.nixlore.dev>
References: <446323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446323/commits/4f6aac77220bc8ef68d95a0e24b4041c9dc596df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 43108bb20733..8521fbea49f9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1256,7 +1256,8 @@ builtins.intersectAttrs super {
       pkgs.postgresql
       pkgs.postgresqlTestHook
     ];
-  }) (doJailbreak super.postgresql-simple-migration);
+    jailbreak = true;
+  }) super.postgresql-simple-migration;
 
   postgresql-simple = addTestToolDepends [
     pkgs.postgresql
