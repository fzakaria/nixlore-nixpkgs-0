From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] haskellPackages.string-random: unbreak by patching tests to use pcre2
Date: Sun, 06 Dec 2026 17:00:12 +0000
Message-ID: <598371.patch.c04ec11e6f7a@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/c04ec11e6f7a548c7bfbc6c4f49196308586fa8d
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 .../configuration-hackage2nix/transitive-broken.yaml      | 5 -----
 pkgs/development/haskell-modules/hackage-packages.nix     | 5 -----
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6cebca4d40b4..72b64ab5925b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -499,6 +499,14 @@ with haskellLib;
     hash = "sha256-E6vgfcUU+cJp38H0GBFaeF7+MWz/AQw4hhrnrNhrfKw=";
   }) super.quickcheck-string-random;
 
+  # 2026-12-06: Switch the tests from pcre-heavy, whose pcre-light depends on pcre, which has been dropped from Nixpkgs, to pcre2
+  # https://github.com/hiratara/hs-string-random/pull/29
+  string-random = appendPatch (fetchpatch {
+    url = "https://github.com/hiratara/hs-string-random/commit/94abe71fd38c809c71de7aefa467ee7fb875fd9b.patch";
+    relative = "core";
+    hash = "sha256-xn2OpYXI8hRRqOqcHoDfw1PZi33uhKVKZbp4duDewXk=";
+  }) (super.string-random.override { pcre-heavy = self.pcre2; });
+
   # Work around -Werror failures until a more permanent solution is released
   # https://github.com/haskell-cryptography/HsOpenSSL/issues/88
   # https://github.com/haskell-cryptography/HsOpenSSL/issues/93
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 22be9bce591c..638ba51cf2a8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -458,7 +458,6 @@ dont-distribute-packages:
  - claferIG
  - claferwiki
  - clash
- - clash-lib-hedgehog
  - clash-protocols
  - clash-protocols-base
  - clash-vexriscv
@@ -920,7 +919,6 @@ dont-distribute-packages:
  - factual-api
  - fadno
  - FailureT
- - fakedata
  - fallingblocks
  - family-tree
  - fast-arithmetic
@@ -1461,7 +1459,6 @@ dont-distribute-packages:
  - heavy-logger-instances
  - hecc
  - hedgehog-checkers-lens
- - hedgehog-fakedata
  - hedgehog-gen-json
  - Hedi
  - hedis-pile
@@ -2817,7 +2814,6 @@ dont-distribute-packages:
  - quickcheck-poly
  - quickcheck-regex
  - quickcheck-relaxng
- - quickcheck-string-random
  - quicktest
  - quipper
  - quipper-algorithms
@@ -3370,7 +3366,6 @@ dont-distribute-packages:
  - strict-containers-lens
  - strict-containers-serialise
  - strict-data
- - string-random
  - string-typelits
  - stripe-haskell
  - stripe-http-client
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5704ffe1786e..0b4815725d33 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -148172,7 +148172,6 @@ self: {
       ];
       description = "Hedgehog Generators for clash-lib";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -238241,7 +238240,6 @@ self: {
       ];
       description = "Library for producing fake data";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -337143,7 +337141,6 @@ self: {
       ];
       description = "Use 'fakedata' with 'hedgehog'";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -593082,7 +593079,6 @@ self: {
       ];
       description = "Helper to build generators with Text.StringRandom";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -695547,7 +695543,6 @@ self: {
       ];
       description = "A library for generating random string from a regular experession";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hstrrand";
       maintainers = [ lib.maintainers.mpscholten ];
     }
