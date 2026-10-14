From: "Kevin Menard" <kevin@nirvdrum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] worktrunk: 0.74.0 -> 0.80.0
Date: Wed, 14 Oct 2026 18:50:16 +0000
Message-ID: <574096.patch.c3f116ed5246@nixpkgs.nixlore.dev>
In-Reply-To: <574096@nixpkgs.nixlore.dev>
References: <574096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574096/commits/c3f116ed5246cbd2012c4f404909db6f32abc0f5
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, add nirvdrum as a maintainer.
---
 pkgs/by-name/wo/worktrunk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index a1ab063cf5bc..eef11a04c4b2 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.74.0";
+  version = "0.80.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uSGGnQ8VmkbSuy8RrdRXEc4thNTlXfdsIolp2wWrGAk=";
+    hash = "sha256-wT9V9A6ty4yCp/wJ9F92AC5SrsQzemEb8/d2NSjH/SY=";
   };
 
-  cargoHash = "sha256-Py/zcsUHT9IGjRDbTntwTaQ9G60auZKVD9G/16bRFuI=";
+  cargoHash = "sha256-CVk7tSdt0eh7MtbbMruU1f4664tlnQPjQ2ovXfRcbIA=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
@@ -58,6 +58,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=output::commit_generation::tests::test_command_exists_known_command"
     # Integration tests use insta snapshots with environment-specific paths
     "--skip=integration_tests::"
+    # Relies on environment-specific behavior. Notably, fails on the r-ryantm update-bot host
+    "--skip=git::repository::working_tree::tests::working_tree_diff_stats_with_untracked_reports_only_a_moves_line_delta"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # These tests probe the live process table — on macOS that means libproc
@@ -91,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       siriobalmelli
       DuskyElf
       yzx9
+      nirvdrum
     ];
   };
 })
