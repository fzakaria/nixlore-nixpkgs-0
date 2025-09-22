From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/75] ruby-modules/testing: builtins.foldl -> builtins.concatStringsSep
Date: Mon, 22 Sep 2025 23:31:46 +0000
Message-ID: <445357.patch.100c9322f583@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/100c9322f583b070ee59753d45699568f195951b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/testing/tap-support.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/testing/tap-support.nix b/pkgs/development/ruby-modules/testing/tap-support.nix
index 000b8a4a53cb..4c85db0892c6 100644
--- a/pkgs/development/ruby-modules/testing/tap-support.nix
+++ b/pkgs/development/ruby-modules/testing/tap-support.nix
@@ -21,7 +21,7 @@ in
     ''
       TAP version 13
       1..${toString (length reports)}''
-    + (foldl' (l: r: l + "\n" + r) "" (map testLine (withIndexes reports)))
+    + (concatStringsSep "\n" (map testLine (withIndexes reports)))
     + ''
 
       # Finished at ${toString currentTime}
