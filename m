From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/68] cabal-cli: refactor
Date: Fri, 06 Feb 2026 21:29:42 +0000
Message-ID: <487760.patch.24898c6c4f48@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/24898c6c4f4839befa0790ffb0984affca8319f8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ca/cabal-cli/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cabal-cli/package.nix b/pkgs/by-name/ca/cabal-cli/package.nix
index 11cb241ad18f..1ef0362a8e9b 100644
--- a/pkgs/by-name/ca/cabal-cli/package.nix
+++ b/pkgs/by-name/ca/cabal-cli/package.nix
@@ -4,17 +4,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "15.0.2";
+buildNpmPackage (finalAttrs: {
   pname = "cabal-cli";
-in
-buildNpmPackage {
-  inherit version pname;
+  version = "15.0.2";
 
   src = fetchFromGitHub {
     owner = "cabal-club";
     repo = "cabal-cli";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-DZ+F+pgPc8WuiBhLgxNO5es5lA996fJdvZyg6QjfrHg=";
   };
 
@@ -30,4 +27,4 @@ buildNpmPackage {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ kototama ];
   };
-}
+})
