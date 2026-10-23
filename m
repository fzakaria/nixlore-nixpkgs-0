From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dprint: remove obsolete test skips
Date: Fri, 23 Oct 2026 05:51:14 +0000
Message-ID: <577677.patch.e30d04d81bc7@nixpkgs.nixlore.dev>
In-Reply-To: <577677@nixpkgs.nixlore.dev>
References: <577677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577677/commits/e30d04d81bc74fc62aab3061da7b2efcd6e6f1e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9191b948b02d09bdda437c9cee636445ee4f8472)
---
 pkgs/by-name/dp/dprint/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index bc9fc8918574..6f0c0e5ecd2d 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -59,13 +59,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    # Require creating directory and network access
-    "--skip=plugins::cache_fs_locks::test"
-    "--skip=utils::lax_single_process_fs_flag::test"
     # Require cargo is running
     "--skip=utils::process::test"
-    # Requires deno for the testing, and making unstable results on darwin
-    "--skip=utils::url::test::unsafe_ignore_cert"
   ];
 
   postInstall =
