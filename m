From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] ruby-modules/testing: builtins.foldl -> builtins.concatStringsSep
Date: Sun, 26 Oct 2025 11:13:05 +0000
Message-ID: <455792.patch.991a1aefce58@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/991a1aefce58b0974d7ba25481bb839846194144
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
