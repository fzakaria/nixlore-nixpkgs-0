From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] stdenv: add removeBinaryBlobsHook
Date: Wed, 02 Dec 2026 11:33:41 +0000
Message-ID: <596565.patch.9f7314b47718@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/9f7314b477181ef12c35bbbabc52edc375fd4dd6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113341.2AFBmDyV9wysa61HyMTiG0BY8ytqt9kWxEhp-qKKy7Y@z>

---
 pkgs/stdenv/darwin/default.nix          |  2 ++
 pkgs/stdenv/generic/make-derivation.nix | 14 +++++++++++++-
 pkgs/stdenv/linux/default.nix           |  3 +++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9eb4dcac930e..b8c6392b280b 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -992,6 +992,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
           prevStage.updateAutotoolsGnuConfigScriptsHook
+          prevStage.removeBinaryBlobsHook
         ];
 
         extraBuildInputs = [ prevStage.apple-sdk ];
@@ -1053,6 +1054,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               xz.out
               zlib.dev
               zlib.out
+              removeBinaryBlobsHook
             ]
             ++ apple-sdk.propagatedBuildInputs
           )
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..cf26e5272b2b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -961,7 +961,19 @@ let
 
     let
       env' =
-        if attrs ? meta.mainProgram then env // { NIX_MAIN_PROGRAM = attrs.meta.mainProgram; } else env;
+        let
+          dontRemoveBinaryBlobs =
+            attrs ? meta.sourceProvenance
+            && (
+              (elem lib.sourceTypes.binaryBytecode meta.sourceProvenance)
+              || (elem lib.sourceTypes.binaryNativeCode meta.sourceProvenance)
+            );
+        in
+        env
+        // {
+          ${if attrs ? meta.mainProgram then "NIX_MAIN_PROGRAM" else null} = attrs.meta.mainProgram;
+          ${if dontRemoveBinaryBlobs then "dontRemoveBinaryBlobs" else null} = true;
+        };
 
       derivationArg = makeDerivationArgument (
         removeAttrs attrs argumentAttrsToRemove
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index f0d8ff0ea613..7cfdd70ffcd7 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -704,6 +704,7 @@ in
           prevStage.patchelf
           # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
           prevStage.updateAutotoolsGnuConfigScriptsHook
+          prevStage.removeBinaryBlobsHook
         ];
 
         cc = prevStage.gcc;
@@ -757,6 +758,7 @@ in
               gcc
               fortify-headers
               gcc-unwrapped
+              removeBinaryBlobsHook
               ;
           in
           # Simple executable tools
@@ -784,6 +786,7 @@ in
               patchelf
               ed
               file
+              removeBinaryBlobsHook
             ]
           # Library dependencies
           ++ map lib.getLib [
