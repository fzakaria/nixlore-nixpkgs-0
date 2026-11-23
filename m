From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction-plugins: recurse into
Date: Mon, 23 Nov 2026 10:40:35 +0000
Message-ID: <592063.patch.94d1271a492a@nixpkgs.nixlore.dev>
In-Reply-To: <592063@nixpkgs.nixlore.dev>
References: <592063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592063/commits/94d1271a492a4a338fab2cee8fc3eda5435ca67b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bde0c99f84b5..246f88fc6fd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2859,7 +2859,7 @@ with pkgs;
 
   dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
 
-  reaction-plugins = reaction.passthru.plugins;
+  reaction-plugins = recurseIntoAttrs reaction.passthru.plugins;
 
   elm2nix = haskell.lib.compose.justStaticExecutables haskellPackages.elm2nix;
 
