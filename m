From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] hooky: Fix using concurrent-output fork
Date: Sat, 21 Nov 2026 00:32:09 +0000
Message-ID: <591097.patch.7df4381d6fad@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/7df4381d6fad78c8b1a25c86ac440bd2b0c22093
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 391942c9dd87..ac8b5cf9ab06 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -7,6 +7,15 @@
 let
   # Remove when haskellPackages is on GHC 9.12
   haskellPackages = haskell.packages.ghc912;
+
+  concurrent-output-fork = haskellPackages.concurrent-output.overrideAttrs (_: {
+    src = fetchFromGitHub {
+      owner = "brandonchinn178";
+      repo = "concurrent-output";
+      rev = "a40a4d16e7836b56a682779c1ac6882739ba6a9b";
+      hash = "sha256-tom9+n6VYTzhf4XlIsUlgZz4yfa8Pe45oSiiwEevrsI=";
+    };
+  });
 in
 
 haskell.lib.compose.justStaticExecutables (
@@ -29,7 +38,7 @@ haskell.lib.compose.justStaticExecutables (
         base
         ansi-terminal
         bytestring
-        concurrent-output
+        concurrent-output-fork
         containers
         deepseq
         directory
