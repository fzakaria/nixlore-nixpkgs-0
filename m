From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.callCabal2nix: support newer cabal-version
Date: Thu, 03 Sep 2026 15:28:25 +0000
Message-ID: <559554.patch.1cadbc70fc56@nixpkgs.nixlore.dev>
In-Reply-To: <559554@nixpkgs.nixlore.dev>
References: <559554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559554/commits/1cadbc70fc564151fb78386b712221efd5dbc0ab
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: #555255
---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 1a00a462b014..a958a937dd0b 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -192,7 +192,7 @@ let
     in
     buildPackages.runCommand "cabal2nix-${name}"
       {
-        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
+        nativeBuildInputs = [ buildPackages.haskellPackages.cabal2nix-unstable ];
         preferLocalBuild = true;
         allowSubstitutes = false;
         env = {
