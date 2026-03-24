From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: cleanup TODO
Date: Tue, 24 Mar 2026 20:05:46 +0000
Message-ID: <503138.patch.ab69777d0413@nixpkgs.nixlore.dev>
In-Reply-To: <503138@nixpkgs.nixlore.dev>
References: <503138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503138/commits/ab69777d041359bed99b2f54fa006f497b28b4a9
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix            | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index e8d85a3e120b..b4eda6a14a1f 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -544,19 +544,7 @@ let
     ++ allPkgconfigDepends
     ++ optionals doCheck (testSystemDepends ++ testFrameworkDepends)
     ++ optionals doBenchmark (benchmarkSystemDepends ++ benchmarkFrameworkDepends);
-  # TODO next rebuild just define as `otherBuildInputsHaskell ++ otherBuildInputsSystem`
-  otherBuildInputs =
-    extraLibraries
-    ++ librarySystemDepends
-    ++ executableSystemDepends
-    ++ executableFrameworkDepends
-    ++ allPkgconfigDepends
-    ++ optionals doCheck (
-      testDepends ++ testHaskellDepends ++ testSystemDepends ++ testFrameworkDepends
-    )
-    ++ optionals doBenchmark (
-      benchmarkDepends ++ benchmarkHaskellDepends ++ benchmarkSystemDepends ++ benchmarkFrameworkDepends
-    );
+  otherBuildInputs = otherBuildInputsHaskell ++ otherBuildInputsSystem;
 
   setupCommand = "./Setup";
 
