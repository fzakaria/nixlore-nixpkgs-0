From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc914.haskell-debugger: fix most test cases
Date: Wed, 04 Mar 2026 18:10:29 +0000
Message-ID: <496626.patch.d51b7ddaadc7@nixpkgs.nixlore.dev>
In-Reply-To: <496626@nixpkgs.nixlore.dev>
References: <496626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496626/commits/d51b7ddaadc79c441fe35edd3b746370964b408e
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix      |  4 ++++
 .../haskell-modules/configuration-nix.nix         | 15 +++++++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 0c6c30554097..e88cb134f6e3 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -254,6 +254,10 @@ self: super:
     # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
     zip = dontCheck super.zip;
 
+    haskell-debugger = overrideCabal (drv: {
+      __darwinAllowLocalNetworking = true; # `runInTerminal` test launches local server
+    }) super.haskell-debugger;
+
     http-streams = super.http-streams.overrideAttrs (drv: {
       __darwinAllowLocalNetworking = true;
     });
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d49e0a9d5e15..f81b8a0bc5fe 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1992,8 +1992,19 @@ builtins.intersectAttrs super {
     broken = false;
   }) super.cabal-install;
 
-  # lots of errors
-  haskell-debugger = dontCheck super.haskell-debugger;
+  haskell-debugger = overrideCabal (drv: {
+    preCheck = ''
+      export HOME=$TMPDIR
+      export PATH="$PWD/dist/build/hdb:$PATH"
+    '';
+    testFlags = drv.testFlags or [ ] ++ builtins.concatMap (x: ["-p" x]) [
+      "! /T79/"            # needs sandbox off and has --package-db related error
+      "! /T130/"           # strange haskell-debugger-view related error
+      "! /T130b/"          # cabal repl errors and has --package-db related error
+      "! /T135/"           # needs sandbox off
+      "! /T169c.internal/" # seems like a stray newline sneaks in somewhere
+    ];
+  }) (addTestToolDepend pkgs.cabal-install super.haskell-debugger);
 
   keid-render-basic = addBuildTool pkgs.glslang super.keid-render-basic;
 
