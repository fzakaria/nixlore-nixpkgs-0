From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] maintainers/haskell/dependencies: work around throwing ghcup alias
Date: Sat, 21 Mar 2026 14:58:04 +0000
Message-ID: <501962.patch.72ee4fc7f9c1@nixpkgs.nixlore.dev>
In-Reply-To: <501962@nixpkgs.nixlore.dev>
References: <501962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501962/commits/72ee4fc7f9c12f48585f43d0e1c858479b56eb60
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/haskell/dependencies.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/haskell/dependencies.nix b/maintainers/scripts/haskell/dependencies.nix
index 718e626f7860..bd3594bcbd07 100644
--- a/maintainers/scripts/haskell/dependencies.nix
+++ b/maintainers/scripts/haskell/dependencies.nix
@@ -1,6 +1,6 @@
 # Nix script to calculate the Haskell dependencies of every haskellPackage. Used by ./hydra-report.hs.
 let
-  pkgs = import ../../.. { };
+  pkgs = import ../../.. { config.allowAliases = false; };
   inherit (pkgs) lib;
   getDeps =
     _: pkg:
