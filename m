From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ameba-ls: 0.1.0 -> 0.2.0
Date: Wed, 26 Aug 2026 18:47:54 +0000
Message-ID: <556801.patch.161574db52bf@nixpkgs.nixlore.dev>
In-Reply-To: <556801@nixpkgs.nixlore.dev>
References: <556801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556801/commits/161574db52bf4c23e551d3dc513d9d2fa7f7a2a7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/crystal-ameba/ameba-ls/releases/tag/v0.2.0

Diff: https://github.com/crystal-ameba/ameba-ls/compare/v0.1.0...v0.2.0

- Unpin crystal version to follow https://github.com/crystal-ameba/ameba-ls/commit/fe640363dd3ff9bd4ffaa7fa932a0843690444e7

- Running crystal2nix also reverts unwanted changes in shards.nix from b3f74569d72d41a016144f3730d3aa107bc6156e
---
 pkgs/by-name/am/ameba-ls/package.nix | 10 +++-------
 pkgs/by-name/am/ameba-ls/shards.nix  | 20 ++++++++++----------
 2 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
index f42369847086..2d8b2412f8c5 100644
--- a/pkgs/by-name/am/ameba-ls/package.nix
+++ b/pkgs/by-name/am/ameba-ls/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  crystal_1_15,
+  crystal,
   versionCheckHook,
   _experimental-update-script-combinators,
   nix-update-script,
@@ -10,13 +10,9 @@
   runCommand,
 }:
 
-let
-  # Use the same Crystal minor version as specified in upstream
-  crystal = crystal_1_15;
-in
 crystal.buildCrystalPackage rec {
   pname = "ameba-ls";
-  version = "0.1.0";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
@@ -24,7 +20,7 @@ crystal.buildCrystalPackage rec {
     owner = "crystal-ameba";
     repo = "ameba-ls";
     tag = "v${version}";
-    hash = "sha256-TEHjR+34wrq24XJNLhWZCEzcDEMDlmUHv0iiF4Z6JlI=";
+    hash = "sha256-0HIs+KpsiIDDh9pqg1bDLAcvCV2M7S5TJGtLycNxndI=";
   };
 
   shardsFile = ./shards.nix;
diff --git a/pkgs/by-name/am/ameba-ls/shards.nix b/pkgs/by-name/am/ameba-ls/shards.nix
index db084ad68864..ccd81919e01f 100644
--- a/pkgs/by-name/am/ameba-ls/shards.nix
+++ b/pkgs/by-name/am/ameba-ls/shards.nix
@@ -1,25 +1,25 @@
 {
-  ameba = {
+  "ameba" = {
     url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "a21dea0b44642f4fc87429283f8b0dd9f1e47a9f";
-    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
+    rev = "v1.7.0";
+    sha256 = "0blfyizcajyrgbfxhiwnvf1xmz3wfx6kpf9jf8x7daxihany4r9z";
   };
-  larimar = {
+  "larimar" = {
     url = "https://github.com/nobodywasishere/larimar.git";
-    rev = "97d37e665f7189a7ec35f54fb65003a8438d6cf0";
-    sha256 = "0s5hnfdybwbfk8sbjzrly2p6xppc5niww14h9cx00xkm8m1rlyj2";
+    rev = "84872f191466e41eb986a905e1559ffb8f160684";
+    sha256 = "0w5l4kx7895hshk3gydn9lrhdvykm8k2whc7j05yqfqk0yx80j6i";
   };
-  lsprotocol = {
+  "lsprotocol" = {
     url = "https://github.com/nobodywasishere/lsprotocol-crystal.git";
     rev = "28986890c7657af4aefea8355ca3f3c7fc2bc9dd";
     sha256 = "0pccgq5g87mnvrhpgw3j22p3wgch8kp1svxcrbz2dha7zvgn65kj";
   };
-  rwlock = {
+  "rwlock" = {
     url = "https://github.com/spider-gazelle/readers-writer.git";
-    tag = "v1.0.7";
+    rev = "v1.0.7";
     sha256 = "1cs4ang50cza7sb5zh94rl1ppwcn9z1l8jjcsshhy4w72wkbqyny";
   };
-  tree_sitter = {
+  "tree_sitter" = {
     url = "https://github.com/crystal-lang-tools/crystal-tree-sitter.git";
     rev = "1d46ca231a641b30b8e7fbbae7eba050f7717a9f";
     sha256 = "16g0ii3b3pmpnwmx2iz9dr1865pgfka7a724dfj62csjavqm5i1k";
