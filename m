From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] haskellPackages.postgresql-simple-migration: refactor override
Date: Mon, 22 Sep 2025 12:34:04 +0000
Message-ID: <445213.patch.3104b066e88f@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/3104b066e88f8744de3a1dc677bb558e903c60ef
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2d32dbc5a664..6e3c0f042565 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1253,7 +1253,8 @@ builtins.intersectAttrs super {
       pkgs.postgresql
       pkgs.postgresqlTestHook
     ];
-  }) (doJailbreak super.postgresql-simple-migration);
+    jailbreak = true;
+  }) super.postgresql-simple-migration;
 
   postgresql-simple = addTestToolDepends [
     pkgs.postgresql
