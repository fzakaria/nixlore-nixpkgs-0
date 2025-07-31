From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] haskellPackages.hsc3: 0.20 -> 0.21
Date: Thu, 31 Jul 2025 10:48:29 +0000
Message-ID: <429810.patch.33e227d64eb5@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/33e227d64eb5125e3196c0bd9d40d8a5be3821fc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches hosc which has been upgraded in Stackage LTS 24. hsc3 isn't
tracked in Stackage still.
---
 .../configuration-hackage2nix/main.yaml       |  4 +-
 .../haskell-modules/hackage-packages.nix      | 55 -------------------
 2 files changed, 2 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index b7629a105ef8..97ba18e1e88d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -29,8 +29,8 @@ default-package-overrides:
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2025-07-26: HLS doesn't support hiedb >= 0.7 yet
   - hiedb < 0.7
-  # 2025-01-17: need to match stackage version of hosc
-  - hsc3 < 0.21
+  # 2025-08-03: need to match stackage version of hosc
+  - hsc3 >= 0.21 && < 0.22
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0e4a39e4462a..26fe60fec9cf 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -345679,60 +345679,6 @@ self: {
   ) { };
 
   "hsc3" = callPackage (
-    {
-      mkDerivation,
-      array,
-      base,
-      binary,
-      bytestring,
-      containers,
-      data-binary-ieee754,
-      data-ordlist,
-      directory,
-      filepath,
-      hosc,
-      mtl,
-      murmur-hash,
-      network,
-      process,
-      random,
-      safe,
-      split,
-      transformers,
-      vector,
-    }:
-    mkDerivation {
-      pname = "hsc3";
-      version = "0.20";
-      sha256 = "1pi2zzcz6xrj5w0ql5g7z6qf2vbchixc871if2yqna8wndakhcc8";
-      enableSeparateDataOutput = true;
-      libraryHaskellDepends = [
-        array
-        base
-        binary
-        bytestring
-        containers
-        data-binary-ieee754
-        data-ordlist
-        directory
-        filepath
-        hosc
-        mtl
-        murmur-hash
-        network
-        process
-        random
-        safe
-        split
-        transformers
-        vector
-      ];
-      description = "Haskell SuperCollider";
-      license = lib.licenses.gpl3Only;
-    }
-  ) { };
-
-  "hsc3_0_21" = callPackage (
     {
       mkDerivation,
       array,
@@ -345783,7 +345729,6 @@ self: {
       ];
       description = "Haskell SuperCollider";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
