From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termscp: mark it as linux-only
Date: Sun, 20 Sep 2026 14:20:06 +0000
Message-ID: <565247.patch.eb419c2f3453@nixpkgs.nixlore.dev>
In-Reply-To: <565247@nixpkgs.nixlore.dev>
References: <565247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565247/commits/eb419c2f34533b1e2c7490c9a3b76f012318e785
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 8190fa2ef87a..d9a0476064d2 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -50,16 +50,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
     "--skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable"
     "--skip=system::environment::tests::test_system_environment_get_config_dir_err"
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    "--skip=system::watcher::test::should_poll_file_removed"
-    "--skip=system::watcher::test::should_poll_file_update"
-    "--skip=system::watcher::test::should_poll_nothing"
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/veeso/termscp/blob/v${finalAttrs.version}/CHANGELOG.md";
@@ -71,6 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       fab
       gepbird
     ];
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = lib.platforms.linux;
   };
 })
