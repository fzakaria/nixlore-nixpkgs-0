From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: enable strictDeps by default
Date: Sat, 18 Apr 2026 20:45:11 +0000
Message-ID: <511230.patch.b2ca6165ba0c@nixpkgs.nixlore.dev>
In-Reply-To: <511230@nixpkgs.nixlore.dev>
References: <511230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511230/commits/b2ca6165ba0c2ec85275151e4ae7e6bc736c6a9e
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 pkgs/development/haskell-modules/generic-builder.nix   | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b175efb5fa36..4147753da810 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1256,6 +1256,7 @@ builtins.intersectAttrs super {
     in
     overrideCabal
       (drv: {
+        strictDeps = false;
         executableSystemDepends = runtimeExecDeps;
         enableSharedExecutables = false;
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..28e215e558cc 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -257,6 +257,7 @@ in
   enableExternalInterpreter ?
     isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup,
   __darwinAllowLocalNetworking ? false,
+  strictDeps ? true,
 }@args:
 
 assert editedCabalFile != null -> revision != null;
@@ -1137,5 +1138,6 @@ lib.fix (
     // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking) {
       inherit __darwinAllowLocalNetworking;
     }
+    // optionalAttrs (strictDeps || args ? strictDeps) { inherit strictDeps; }
   )
 )
