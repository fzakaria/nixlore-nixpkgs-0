From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts: remove unused let bindings
Date: Fri, 01 May 2026 21:48:17 +0000
Message-ID: <515630.patch.7acc0de8d247@nixpkgs.nixlore.dev>
In-Reply-To: <515630@nixpkgs.nixlore.dev>
References: <515630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515630/commits/7acc0de8d2475eb171d72cd8b022e884d501a83d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using deadnix; split from #514611.
---
 maintainers/scripts/check-hydra-by-maintainer.nix   | 3 ---
 maintainers/scripts/update-ruby-packages.checks.nix | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 29e7d146456c..21e16c88c340 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -68,9 +68,6 @@ pkgs.stdenvNoCC.mkDerivation {
   '';
   shellHook =
     let
-      # trying to only add spaces as necessary for optional args
-      # with optStr don't need spaces between nix templating
-      optStr = cond: string: lib.optionalString cond "${string} ";
       args = [
         "hydra-check"
       ]
diff --git a/maintainers/scripts/update-ruby-packages.checks.nix b/maintainers/scripts/update-ruby-packages.checks.nix
index 8df808beae69..d08c695f0e1d 100644
--- a/maintainers/scripts/update-ruby-packages.checks.nix
+++ b/maintainers/scripts/update-ruby-packages.checks.nix
@@ -17,12 +17,9 @@ in
 let
   inherit (builtins)
     attrNames
-    concatStrings
     filter
-    genList
     isNull
     length
-    stringLength
     toJSON
     ;
   inherit (pkgs.lib)
