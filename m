From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] deno: replace self-update patch with cargo feature change
Date: Thu, 26 Feb 2026 16:51:41 +0000
Message-ID: <494427.patch.6dc595bebcee@nixpkgs.nixlore.dev>
In-Reply-To: <494427@nixpkgs.nixlore.dev>
References: <494427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494427/commits/6dc595bebcee059cd9a32d1c86f922471e7341a9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48ead28608e08de28c87547440b3d1a876b67fd3)
---
 pkgs/by-name/de/deno/package.nix              | 18 +++--
 .../0000-remove-deno-upgrade-check.patch      | 41 -----------
 .../patches/0001-remove-deno-upgrade.patch    | 73 -------------------
 3 files changed, 10 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
 delete mode 100644 pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 8c8f35d1000e..fb93ee9f18fd 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -42,14 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-EN87p8wX5QAzf3cWfX8I/+XzYRc9rA5EWj996iUpSPg=";
 
   patches = [
-    # Patch out the remote upgrade (deno update) check.
-    # Not a blocker in the build sandbox, since implementation and tests are
-    # considerately written for no external networking, but removing brings
-    # in-line with common nixpkgs practice.
-    ./patches/0000-remove-deno-upgrade-check.patch
-    # Patch out the upgrade sub-command since that wouldn't correctly upgrade
-    # deno from nixpkgs.
-    ./patches/0001-remove-deno-upgrade.patch
     ./patches/0002-tests-replace-hardcoded-paths.patch
     ./patches/0003-tests-linux-no-chown.patch
     ./patches/0004-tests-darwin-fixes.patch
@@ -88,6 +80,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFlags = [ "--package=cli" ];
 
+  # Disable the default feature `upgrade` (which controls the self-update subcommand and update checks)
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "__vendored_zlib_ng"
+  ];
+
   # work around "error: unknown warning group '-Wunused-but-set-parameter'"
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unknown-warning-option";
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
@@ -172,6 +170,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Use of VSOCK, might not be available on all platforms
     "--skip=js_unit_tests::serve_test"
     "--skip=js_unit_tests::fetch_test"
+
+    # We disable the upgrade feature on purpose
+    "--skip=upgrade::upgrade_prompt"
+    "--skip=upgrade::upgrade_invalid_lockfile"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Expects specific shared libraries from macOS to be linked
diff --git a/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch b/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
deleted file mode 100644
index 48e95530ca5c..000000000000
--- a/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-
-diff --git a/cli/tools/upgrade.rs b/cli/tools/upgrade.rs
-index 3f4bcc8c7..74d5805a3 100644
---- a/cli/tools/upgrade.rs
-+++ b/cli/tools/upgrade.rs
-@@ -310,10 +310,7 @@ async fn print_release_notes(
- }
- 
- pub fn upgrade_check_enabled() -> bool {
--  matches!(
--    env::var("DENO_NO_UPDATE_CHECK"),
--    Err(env::VarError::NotPresent)
--  )
-+  false
- }
- 
- pub fn check_for_upgrades(
-diff --git a/cli/args/flags.rs b/cli/args/flags.rs
-index e1bc861e4..612599c4c 100644
---- a/cli/args/flags.rs
-+++ b/cli/args/flags.rs
-@@ -1283,7 +1283,6 @@ static ENV_VARIABLES_HELP: &str = cstr!(
-                          database.
-   <g>DENO_EMIT_CACHE_MODE</>   Control if the transpiled sources should be cached.
-   <g>DENO_NO_PACKAGE_JSON</>   Disables auto-resolution of package.json
--  <g>DENO_NO_UPDATE_CHECK</>   Set to disable checking if a newer Deno version is available
-   <g>DENO_SERVE_ADDRESS</>     Override address for Deno.serve
-                          Example: "tcp:0.0.0.0:8080", "unix:/tmp/deno.sock", or "vsock:1234:5678"
-   <g>DENO_AUTO_SERVE</>        If the entrypoint contains export default { fetch }, `deno run`
-diff --git a/tests/integration/upgrade_tests.rs b/tests/integration/upgrade_tests.rs
-index b342c17f7..1f54292f0 100644
---- a/tests/integration/upgrade_tests.rs
-+++ b/tests/integration/upgrade_tests.rs
-@@ -43,6 +43,7 @@ fn upgrade_invalid_lockfile() {
-   );
- }
- 
-+#[ignore]
- #[flaky_test::flaky_test]
- fn upgrade_prompt() {
-   let context = upgrade_context();
diff --git a/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch b/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch
deleted file mode 100644
index fa67e84b79de..000000000000
--- a/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-diff --git a/cli/args/flags.rs b/cli/args/flags.rs
-index e1bc861e4..05f070563 100644
---- a/cli/args/flags.rs
-+++ b/cli/args/flags.rs
-@@ -1349,8 +1349,6 @@ static DENO_HELP: &str = cstr!(
-     <g>test</>         Run tests
-                   <p(245)>deno test  |  deno test test.ts</>
-     <g>publish</>      Publish the current working directory's package or workspace
--    <g>upgrade</>      Upgrade deno executable to given version
--                  <p(245)>deno upgrade  |  deno upgrade 1.45.0  |  deno upgrade canary</>
- {after-help}
- 
- <y>Docs:</> https://docs.deno.com
-@@ -1536,7 +1534,6 @@ pub fn flags_from_vec(args: Vec<OsString>) -> clap::error::Result<Flags> {
-         "types" => types_parse(&mut flags, &mut m),
-         "uninstall" => uninstall_parse(&mut flags, &mut m),
-         "update" => outdated_parse(&mut flags, &mut m, true)?,
--        "upgrade" => upgrade_parse(&mut flags, &mut m),
-         "vendor" => vendor_parse(&mut flags, &mut m),
-         "publish" => publish_parse(&mut flags, &mut m)?,
-         _ => unreachable!(),
-@@ -1797,7 +1794,6 @@ pub fn clap_root() -> Command {
-         .subcommand(test_subcommand())
-         .subcommand(types_subcommand())
-         .subcommand(update_subcommand())
--        .subcommand(upgrade_subcommand())
-         .subcommand(vendor_subcommand());
- 
-       let help = help_subcommand(&cmd);
-@@ -6644,6 +6640,7 @@ mod tests {
-     assert_eq!(flags2, flags);
-   }
- 
-+  #[ignore]
-   #[test]
-   fn upgrade() {
-     let r = flags_from_vec(svec!["deno", "upgrade", "--dry-run", "--force"]);
-@@ -6665,6 +6662,7 @@ mod tests {
-     );
-   }
- 
-+  #[ignore]
-   #[test]
-   fn upgrade_with_output_flag() {
-     let r = flags_from_vec(svec!["deno", "upgrade", "--output", "example.txt"]);
-@@ -10599,6 +10597,7 @@ mod tests {
-     );
-   }
- 
-+  #[ignore]
-   #[test]
-   fn upgrade_with_ca_file() {
-     let r = flags_from_vec(svec!["deno", "upgrade", "--cert", "example.crt"]);
-@@ -10620,6 +10619,7 @@ mod tests {
-     );
-   }
- 
-+  #[ignore]
-   #[test]
-   fn upgrade_release_candidate() {
-     let r = flags_from_vec(svec!["deno", "upgrade", "--rc"]);
-diff --git a/tests/integration/upgrade_tests.rs b/tests/integration/upgrade_tests.rs
-index b342c17f7..a6c2aafc6 100644
---- a/tests/integration/upgrade_tests.rs
-+++ b/tests/integration/upgrade_tests.rs
-@@ -9,6 +9,7 @@ use test_util::TestContext;
- use test_util::assert_starts_with;
- use util::TestContextBuilder;
- 
-+#[ignore]
- #[flaky_test::flaky_test]
- fn upgrade_invalid_lockfile() {
-   let context = upgrade_context();
