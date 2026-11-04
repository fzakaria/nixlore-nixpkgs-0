From: "Kevin Menard" <kevin@nirvdrum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.80.0 -> 0.81.0
Date: Wed, 04 Nov 2026 19:22:10 +0000
Message-ID: <583294.patch.cbcd950609ff@nixpkgs.nixlore.dev>
In-Reply-To: <583294@nixpkgs.nixlore.dev>
References: <583294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583294/commits/cbcd950609fff9d4b873105d7e69c987d46686dd
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worktrunk 0.81.0 introduced new tests that spawn `python3` children,
so add python3 to nativeCheckInputs.

This release is breaking for hook scripts: they no longer receive
their context as JSON on stdin.

See the changelog for the full list of changes:
https://github.com/max-sixty/worktrunk/blob/v0.81.0/CHANGELOG.md
---
 pkgs/by-name/wo/worktrunk/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 53088f243d86..ad56c886387d 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   gitMinimal,
+  python3,
   installShellFiles,
   installAgentSkills,
   versionCheckHook,
@@ -13,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.80.0";
+  version = "0.81.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wT9V9A6ty4yCp/wJ9F92AC5SrsQzemEb8/d2NSjH/SY=";
+    hash = "sha256-Sgim8WgH5nGr1GhSZRtwkRu87b/S2W9gp7eHgtTGBAo=";
   };
 
-  cargoHash = "sha256-CVk7tSdt0eh7MtbbMruU1f4664tlnQPjQ2ovXfRcbIA=";
+  cargoHash = "sha256-cJ5rd4+5IIxuUTWWAe5DF2cDU+lyZVMUq+l+I029peU=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
@@ -51,7 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/wt config shell completions zsh)
   '';
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    python3
+  ];
 
   checkFlags = [
     # Integration tests use insta snapshots with environment-specific paths
