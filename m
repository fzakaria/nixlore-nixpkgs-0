From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: regenerate hackage packages after libtensorflow drop
Date: Thu, 08 Oct 2026 07:25:11 +0000
Message-ID: <571628.patch.916ccf6da3e2@nixpkgs.nixlore.dev>
In-Reply-To: <571628@nixpkgs.nixlore.dev>
References: <571628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571628/commits/916ccf6da3e2f7d943ad6ad07cc0d9694668a49c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval with allowAliases = false, broken by #571207.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0c8ae9e83f68..7464813ddf49 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -694071,7 +694071,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libtensorflow; };
+  ) { libtensorflow = null; };
 
   tensorflow-core-ops = callPackage (
     {
