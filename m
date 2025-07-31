From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] haskellPackages.haddock-use-refs: drop outdated broken flag
Date: Thu, 31 Jul 2025 10:48:44 +0000
Message-ID: <429810.patch.e89cc35c70f1@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/e89cc35c70f16afca01296ded83ac8950ea48c7b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml   | 1 -
 .../configuration-hackage2nix/transitive-broken.yaml        | 4 ----
 pkgs/development/haskell-modules/hackage-packages.nix       | 6 ------
 3 files changed, 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 49c955e2306d..b6dc338675b3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2276,7 +2276,6 @@ broken-packages:
   - haddock-api # failure in job https://hydra.nixos.org/build/233216515 at 2023-09-02
   - haddock-leksah # failure in job https://hydra.nixos.org/build/233206878 at 2023-09-02
   - haddock-test # failure in job https://hydra.nixos.org/build/233246641 at 2023-09-02
-  - haddock-use-refs # failure in job https://hydra.nixos.org/build/295094009 at 2025-04-22
   - hadoop-formats # failure in job https://hydra.nixos.org/build/233224647 at 2023-09-02
   - hadoop-rpc # failure in job https://hydra.nixos.org/build/233247222 at 2023-09-02
   - hadoop-streaming # failure in job https://hydra.nixos.org/build/233229895 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index a155893599dc..1e13d3683627 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -141,7 +141,6 @@ dont-distribute-packages:
  - attenuation-profunctors
  - AttoJson
  - attoparsec-enumerator
- - attoparsec-isotropic
  - attoparsec-iteratee
  - attoparsec-text-enumerator
  - atuin
@@ -1095,7 +1094,6 @@ dont-distribute-packages:
  - git-fmt
  - git-gpush
  - git-object
- - git-phoenix
  - git-remote-ipfs
  - git-sanity
  - gitdo
@@ -1988,7 +1986,6 @@ dont-distribute-packages:
  - layered-state
  - layouting
  - lazy-hash-cache
- - lazy-scope
  - lda
  - ldap-scim-bridge
  - ldapply
@@ -3467,7 +3464,6 @@ dont-distribute-packages:
  - toxcore-c
  - toysolver
  - tpb
- - trace-embrace
  - tracing-control
  - trajectory
  - trans-fx-data
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4b3a5663f0ae..3f849c7e0191 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -89033,7 +89033,6 @@ self: {
       doHaddock = false;
       description = "right-to-left parser backward compatible with attoparsec";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -266966,7 +266965,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Recover Git repositories from disk recovery tool output (photorec)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "git-phoenix";
     }
   ) { };
@@ -289463,8 +289461,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Eliminate warnings for names referred in Haddock only";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -408003,7 +407999,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Alternative lazy ByteString and ST-like IO Handle";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -674720,7 +674715,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Smart version of Debug.Trace module";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
