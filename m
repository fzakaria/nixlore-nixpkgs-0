From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: remove redundant strictDeps from rust packages
Date: Sat, 17 Oct 2026 16:00:44 +0000
Message-ID: <575311.patch.daaa30c2943a@nixpkgs.nixlore.dev>
In-Reply-To: <575311@nixpkgs.nixlore.dev>
References: <575311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575311/commits/daaa30c2943a85c5df4b09d0dbd59384bb844920
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/vim-clap/default.nix      | 2 --
 pkgs/by-name/ca/cargo-bundle/package.nix                        | 2 --
 pkgs/by-name/km/kmodigest/package.nix                           | 2 --
 pkgs/by-name/wo/wordcraft/package.nix                           | 2 --
 4 files changed, 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index 4b2580557baf..0a9e609cdc44 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -33,8 +33,6 @@ let
     pname = "maple";
     inherit version src meta;
 
-    strictDeps = false;
-
     cargoHash = "sha256-RMDlLpPWDLHCRWLz7NAAQhp6FhKA7aNYqx9MCqR8vYM=";
 
     cargoPatches = [
diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 4887fe185730..0d79490962ab 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -15,8 +15,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bundle";
   version = "0.12.0";
 
-  strictDeps = true;
-
   # git source doesn't ship a cargo.lock
   src = fetchCrate {
     inherit (finalAttrs) pname version;
diff --git a/pkgs/by-name/km/kmodigest/package.nix b/pkgs/by-name/km/kmodigest/package.nix
index 855363271bb3..1c61fe0a2032 100644
--- a/pkgs/by-name/km/kmodigest/package.nix
+++ b/pkgs/by-name/km/kmodigest/package.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [ "--max-fail=all" ];
 
-  strictDeps = true;
-
   meta = {
     description = "Tool to produce deterministic Linux kernel module signatures and certificates";
     homepage = "https://github.com/emilazy/boot-security-tools/tree/main/kmodigest";
diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index e2ed89f08d2e..b856fd1f61e7 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -39,8 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
   version = "0.6.1";
 
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "wordcraft";
