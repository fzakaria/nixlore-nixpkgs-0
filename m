From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deno: patch out upgrade check and subcommand
Date: Fri, 25 Jul 2025 14:19:10 +0000
Message-ID: <428354.patch.13a5891f1207@nixpkgs.nixlore.dev>
In-Reply-To: <428354@nixpkgs.nixlore.dev>
References: <428354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428354/commits/13a5891f1207aaf7306e24bc99f3e304364dcdf9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move patches to subdir and rename with ordering.
---
 pkgs/by-name/de/deno/package.nix              | 14 +++-
 .../0000-remove-deno-upgrade-check.patch      | 41 ++++++++++
 .../patches/0001-remove-deno-upgrade.patch    | 73 ++++++++++++++++++
 .../0002-tests-replace-hardcoded-paths.patch  | 44 +++++++++++
 .../patches/0003-tests-linux-no-chown.patch   | 77 +++++++++++++++++++
 .../patches/0004-tests-darwin-fixes.patch     | 43 +++++++++++
 .../de/deno/tests-darwin-differences.patch    | 43 -----------
 pkgs/by-name/de/deno/tests-no-chown.patch     | 77 -------------------
 .../deno/tests-replace-hardcoded-paths.patch  | 44 -----------
 9 files changed, 289 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
 create mode 100644 pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch
 create mode 100644 pkgs/by-name/de/deno/patches/0002-tests-replace-hardcoded-paths.patch
 create mode 100644 pkgs/by-name/de/deno/patches/0003-tests-linux-no-chown.patch
 create mode 100644 pkgs/by-name/de/deno/patches/0004-tests-darwin-fixes.patch
 delete mode 100644 pkgs/by-name/de/deno/tests-darwin-differences.patch
 delete mode 100644 pkgs/by-name/de/deno/tests-no-chown.patch
 delete mode 100644 pkgs/by-name/de/deno/tests-replace-hardcoded-paths.patch

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 5ece4a05954e..c3abdb168673 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -43,9 +43,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-ZEWSnath9v04wU1VyFDAx3LANnVhfE5s93jX4QW3XlI=";
 
   patches = [
-    ./tests-replace-hardcoded-paths.patch
-    ./tests-darwin-differences.patch
-    ./tests-no-chown.patch
+    # Patch out the remote upgrade (deno update) check.
+    # Not a blocker in the build sandbox, since implementation and tests are
+    # considerately written for no external networking, but removing brings
+    # in-line with common nixpkgs practice.
+    ./patches/0000-remove-deno-upgrade-check.patch
+    # Patch out the upgrade sub-command since that wouldn't correctly upgrade
+    # deno from nixpkgs.
+    ./patches/0001-remove-deno-upgrade.patch
+    ./patches/0002-tests-replace-hardcoded-paths.patch
+    ./patches/0003-tests-linux-no-chown.patch
+    ./patches/0004-tests-darwin-fixes.patch
   ];
   postPatch =
     ''
diff --git a/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch b/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
new file mode 100644
index 000000000000..48e95530ca5c
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0000-remove-deno-upgrade-check.patch
@@ -0,0 +1,41 @@
+
+diff --git a/cli/tools/upgrade.rs b/cli/tools/upgrade.rs
+index 3f4bcc8c7..74d5805a3 100644
+--- a/cli/tools/upgrade.rs
++++ b/cli/tools/upgrade.rs
+@@ -310,10 +310,7 @@ async fn print_release_notes(
+ }
+ 
+ pub fn upgrade_check_enabled() -> bool {
+-  matches!(
+-    env::var("DENO_NO_UPDATE_CHECK"),
+-    Err(env::VarError::NotPresent)
+-  )
++  false
+ }
+ 
+ pub fn check_for_upgrades(
+diff --git a/cli/args/flags.rs b/cli/args/flags.rs
+index e1bc861e4..612599c4c 100644
+--- a/cli/args/flags.rs
++++ b/cli/args/flags.rs
+@@ -1283,7 +1283,6 @@ static ENV_VARIABLES_HELP: &str = cstr!(
+                          database.
+   <g>DENO_EMIT_CACHE_MODE</>   Control if the transpiled sources should be cached.
+   <g>DENO_NO_PACKAGE_JSON</>   Disables auto-resolution of package.json
+-  <g>DENO_NO_UPDATE_CHECK</>   Set to disable checking if a newer Deno version is available
+   <g>DENO_SERVE_ADDRESS</>     Override address for Deno.serve
+                          Example: "tcp:0.0.0.0:8080", "unix:/tmp/deno.sock", or "vsock:1234:5678"
+   <g>DENO_AUTO_SERVE</>        If the entrypoint contains export default { fetch }, `deno run`
+diff --git a/tests/integration/upgrade_tests.rs b/tests/integration/upgrade_tests.rs
+index b342c17f7..1f54292f0 100644
+--- a/tests/integration/upgrade_tests.rs
++++ b/tests/integration/upgrade_tests.rs
+@@ -43,6 +43,7 @@ fn upgrade_invalid_lockfile() {
+   );
+ }
+ 
++#[ignore]
+ #[flaky_test::flaky_test]
+ fn upgrade_prompt() {
+   let context = upgrade_context();
diff --git a/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch b/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch
new file mode 100644
index 000000000000..fa67e84b79de
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0001-remove-deno-upgrade.patch
@@ -0,0 +1,73 @@
+diff --git a/cli/args/flags.rs b/cli/args/flags.rs
+index e1bc861e4..05f070563 100644
+--- a/cli/args/flags.rs
++++ b/cli/args/flags.rs
+@@ -1349,8 +1349,6 @@ static DENO_HELP: &str = cstr!(
+     <g>test</>         Run tests
+                   <p(245)>deno test  |  deno test test.ts</>
+     <g>publish</>      Publish the current working directory's package or workspace
+-    <g>upgrade</>      Upgrade deno executable to given version
+-                  <p(245)>deno upgrade  |  deno upgrade 1.45.0  |  deno upgrade canary</>
+ {after-help}
+ 
+ <y>Docs:</> https://docs.deno.com
+@@ -1536,7 +1534,6 @@ pub fn flags_from_vec(args: Vec<OsString>) -> clap::error::Result<Flags> {
+         "types" => types_parse(&mut flags, &mut m),
+         "uninstall" => uninstall_parse(&mut flags, &mut m),
+         "update" => outdated_parse(&mut flags, &mut m, true)?,
+-        "upgrade" => upgrade_parse(&mut flags, &mut m),
+         "vendor" => vendor_parse(&mut flags, &mut m),
+         "publish" => publish_parse(&mut flags, &mut m)?,
+         _ => unreachable!(),
+@@ -1797,7 +1794,6 @@ pub fn clap_root() -> Command {
+         .subcommand(test_subcommand())
+         .subcommand(types_subcommand())
+         .subcommand(update_subcommand())
+-        .subcommand(upgrade_subcommand())
+         .subcommand(vendor_subcommand());
+ 
+       let help = help_subcommand(&cmd);
+@@ -6644,6 +6640,7 @@ mod tests {
+     assert_eq!(flags2, flags);
+   }
+ 
++  #[ignore]
+   #[test]
+   fn upgrade() {
+     let r = flags_from_vec(svec!["deno", "upgrade", "--dry-run", "--force"]);
+@@ -6665,6 +6662,7 @@ mod tests {
+     );
+   }
+ 
++  #[ignore]
+   #[test]
+   fn upgrade_with_output_flag() {
+     let r = flags_from_vec(svec!["deno", "upgrade", "--output", "example.txt"]);
+@@ -10599,6 +10597,7 @@ mod tests {
+     );
+   }
+ 
++  #[ignore]
+   #[test]
+   fn upgrade_with_ca_file() {
+     let r = flags_from_vec(svec!["deno", "upgrade", "--cert", "example.crt"]);
+@@ -10620,6 +10619,7 @@ mod tests {
+     );
+   }
+ 
++  #[ignore]
+   #[test]
+   fn upgrade_release_candidate() {
+     let r = flags_from_vec(svec!["deno", "upgrade", "--rc"]);
+diff --git a/tests/integration/upgrade_tests.rs b/tests/integration/upgrade_tests.rs
+index b342c17f7..a6c2aafc6 100644
+--- a/tests/integration/upgrade_tests.rs
++++ b/tests/integration/upgrade_tests.rs
+@@ -9,6 +9,7 @@ use test_util::TestContext;
+ use test_util::assert_starts_with;
+ use util::TestContextBuilder;
+ 
++#[ignore]
+ #[flaky_test::flaky_test]
+ fn upgrade_invalid_lockfile() {
+   let context = upgrade_context();
diff --git a/pkgs/by-name/de/deno/patches/0002-tests-replace-hardcoded-paths.patch b/pkgs/by-name/de/deno/patches/0002-tests-replace-hardcoded-paths.patch
new file mode 100644
index 000000000000..a636298f7688
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0002-tests-replace-hardcoded-paths.patch
@@ -0,0 +1,44 @@
+diff --git a/tests/unit/serve_test.ts b/tests/unit/serve_test.ts
+index 6373fbb3a..2b43226f6 100644
+--- a/tests/unit/serve_test.ts
++++ b/tests/unit/serve_test.ts
+@@ -4218,7 +4218,7 @@ Deno.test(
+       },
+     );
+     await promise;
+-    const e = await execCode3("/usr/bin/sh", [
++    const e = await execCode3("sh", [
+       "-c",
+       `curl --stderr - -N --compressed --no-progress-meter http://localhost:${servePort}`,
+     ]);
+diff --git a/tests/unit_node/process_test.ts b/tests/unit_node/process_test.ts
+index fe6f43b3e..29916019a 100644
+--- a/tests/unit_node/process_test.ts
++++ b/tests/unit_node/process_test.ts
+@@ -509,7 +509,7 @@ Deno.test({
+     const scriptPath = "./testdata/process_stdin.ts";
+     const filePath = "./testdata/process_stdin_dummy.txt";
+ 
+-    const shell = Deno.build.os === "windows" ? "cmd.exe" : "/bin/sh";
++    const shell = Deno.build.os === "windows" ? "cmd.exe" : "sh";
+     const cmd = `"${Deno.execPath()}" run ${scriptPath} < ${filePath}`;
+     const args = Deno.build.os === "windows" ? ["/d", "/c", cmd] : ["-c", cmd];
+ 
+@@ -569,7 +569,7 @@ Deno.test({
+       listener.close();
+     });
+ 
+-    const shell = "/bin/bash";
++    const shell = "bash";
+     const cmd =
+       `"${Deno.execPath()}" run ${scriptPath} < /dev/tcp/127.0.0.1/9000`;
+     const args = ["-c", cmd];
+@@ -620,7 +620,7 @@ Deno.test({
+     const scriptPath = "./testdata/process_stdin.ts";
+     const directoryPath = "./testdata/";
+ 
+-    const shell = "/bin/bash";
++    const shell = "bash";
+     const cmd = `"${Deno.execPath()}" run ${scriptPath} < ${directoryPath}`;
+     const args = ["-c", cmd];
+ 
diff --git a/pkgs/by-name/de/deno/patches/0003-tests-linux-no-chown.patch b/pkgs/by-name/de/deno/patches/0003-tests-linux-no-chown.patch
new file mode 100644
index 000000000000..dd4e03b0b35b
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0003-tests-linux-no-chown.patch
@@ -0,0 +1,77 @@
+Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.
+
+diff --git a/tests/unit/chown_test.ts b/tests/unit/chown_test.ts
+index 99e7dd4..a343122 100644
+--- a/tests/unit/chown_test.ts
++++ b/tests/unit/chown_test.ts
+@@ -69,7 +69,7 @@ Deno.test(
+ );
+ 
+ Deno.test(
+-  { permissions: { write: true }, ignore: Deno.build.os == "windows" },
++  { permissions: { write: true }, ignore: Deno.build.os == "windows" || Deno.build.os === "linux" },
+   function chownSyncPermissionDenied() {
+     const dirPath = Deno.makeTempDirSync();
+     const filePath = dirPath + "/chown_test_file.txt";
+@@ -84,7 +84,7 @@ Deno.test(
+ );
+ 
+ Deno.test(
+-  { permissions: { write: true }, ignore: Deno.build.os == "windows" },
++  { permissions: { write: true }, ignore: Deno.build.os == "windows" || Deno.build.os === "linux" },
+   async function chownPermissionDenied() {
+     const dirPath = await Deno.makeTempDir();
+     const filePath = dirPath + "/chown_test_file.txt";
+diff --git a/tests/unit/command_test.ts b/tests/unit/command_test.ts
+index fa941df..9292864 100644
+--- a/tests/unit/command_test.ts
++++ b/tests/unit/command_test.ts
+@@ -755,7 +755,7 @@ Deno.test(
+ Deno.test(
+   {
+     permissions: { run: true, read: true },
+-    ignore: Deno.build.os === "windows",
++    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
+   },
+   async function commandUid() {
+     const { stdout } = await new Deno.Command("id", {
+@@ -778,7 +778,7 @@ Deno.test(
+ Deno.test(
+   {
+     permissions: { run: true, read: true },
+-    ignore: Deno.build.os === "windows",
++    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
+   },
+   function commandSyncUid() {
+     const { stdout } = new Deno.Command("id", {
+@@ -801,7 +801,7 @@ Deno.test(
+ Deno.test(
+   {
+     permissions: { run: true, read: true },
+-    ignore: Deno.build.os === "windows",
++    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
+   },
+   async function commandGid() {
+     const { stdout } = await new Deno.Command("id", {
+@@ -824,7 +824,7 @@ Deno.test(
+ Deno.test(
+   {
+     permissions: { run: true, read: true },
+-    ignore: Deno.build.os === "windows",
++    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
+   },
+   function commandSyncGid() {
+     const { stdout } = new Deno.Command("id", {
+diff --git a/tests/unit_node/_fs/_fs_handle_test.ts b/tests/unit_node/_fs/_fs_handle_test.ts
+index 6bf37b6..3a4567f 100644
+--- a/tests/unit_node/_fs/_fs_handle_test.ts
++++ b/tests/unit_node/_fs/_fs_handle_test.ts
+@@ -276,7 +276,7 @@ Deno.test({
+ 
+ Deno.test({
+   name: "[node/fs filehandle.chown] Change owner of the file",
+-  ignore: Deno.build.os === "windows",
++  ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
+   async fn() {
+     const fileHandle = await fs.open(testData);
+ 
diff --git a/pkgs/by-name/de/deno/patches/0004-tests-darwin-fixes.patch b/pkgs/by-name/de/deno/patches/0004-tests-darwin-fixes.patch
new file mode 100644
index 000000000000..21ff5edb543c
--- /dev/null
+++ b/pkgs/by-name/de/deno/patches/0004-tests-darwin-fixes.patch
@@ -0,0 +1,43 @@
+Disable codesign check and a Darwin-specific temp dir workaround.
+
+Note: the darwin.sigtool package includes a codesign utility, but it doesn't support the -v flag used in this test.
+
+diff --git a/tests/integration/compile_tests.rs b/tests/integration/compile_tests.rs
+index 503538d24..ca89e3133 100644
+--- a/tests/integration/compile_tests.rs
++++ b/tests/integration/compile_tests.rs
+@@ -32,17 +32,6 @@ fn compile_basic() {
+     output.assert_matches_text("Welcome to Deno!\n");
+   }
+ 
+-  // On arm64 macOS, check if `codesign -v` passes
+-  #[cfg(all(target_os = "macos", target_arch = "aarch64"))]
+-  {
+-    let output = std::process::Command::new("codesign")
+-      .arg("-v")
+-      .arg(&exe)
+-      .output()
+-      .unwrap();
+-    assert!(output.status.success());
+-  }
+-
+   // now ensure this works when the deno_dir is readonly
+   let readonly_dir = dir.path().join("readonly");
+   readonly_dir.make_dir_readonly();
+diff --git a/tests/unit/dir_test.ts b/tests/unit/dir_test.ts
+index 757c8fec3..22b999820 100644
+--- a/tests/unit/dir_test.ts
++++ b/tests/unit/dir_test.ts
+@@ -12,11 +12,7 @@ Deno.test(
+     const path = Deno.makeTempDirSync();
+     Deno.chdir(path);
+     const current = Deno.cwd();
+-    if (Deno.build.os === "darwin") {
+-      assertEquals(current, "/private" + path);
+-    } else {
+-      assertEquals(current, path);
+-    }
++    assertEquals(current, path);
+     Deno.chdir(initialdir);
+   },
+ );
diff --git a/pkgs/by-name/de/deno/tests-darwin-differences.patch b/pkgs/by-name/de/deno/tests-darwin-differences.patch
deleted file mode 100644
index 21ff5edb543c..000000000000
--- a/pkgs/by-name/de/deno/tests-darwin-differences.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-Disable codesign check and a Darwin-specific temp dir workaround.
-
-Note: the darwin.sigtool package includes a codesign utility, but it doesn't support the -v flag used in this test.
-
-diff --git a/tests/integration/compile_tests.rs b/tests/integration/compile_tests.rs
-index 503538d24..ca89e3133 100644
---- a/tests/integration/compile_tests.rs
-+++ b/tests/integration/compile_tests.rs
-@@ -32,17 +32,6 @@ fn compile_basic() {
-     output.assert_matches_text("Welcome to Deno!\n");
-   }
- 
--  // On arm64 macOS, check if `codesign -v` passes
--  #[cfg(all(target_os = "macos", target_arch = "aarch64"))]
--  {
--    let output = std::process::Command::new("codesign")
--      .arg("-v")
--      .arg(&exe)
--      .output()
--      .unwrap();
--    assert!(output.status.success());
--  }
--
-   // now ensure this works when the deno_dir is readonly
-   let readonly_dir = dir.path().join("readonly");
-   readonly_dir.make_dir_readonly();
-diff --git a/tests/unit/dir_test.ts b/tests/unit/dir_test.ts
-index 757c8fec3..22b999820 100644
---- a/tests/unit/dir_test.ts
-+++ b/tests/unit/dir_test.ts
-@@ -12,11 +12,7 @@ Deno.test(
-     const path = Deno.makeTempDirSync();
-     Deno.chdir(path);
-     const current = Deno.cwd();
--    if (Deno.build.os === "darwin") {
--      assertEquals(current, "/private" + path);
--    } else {
--      assertEquals(current, path);
--    }
-+    assertEquals(current, path);
-     Deno.chdir(initialdir);
-   },
- );
diff --git a/pkgs/by-name/de/deno/tests-no-chown.patch b/pkgs/by-name/de/deno/tests-no-chown.patch
deleted file mode 100644
index dd4e03b0b35b..000000000000
--- a/pkgs/by-name/de/deno/tests-no-chown.patch
+++ /dev/null
@@ -1,77 +0,0 @@
-Disable chown, uid and gid tests on Linux. These fail in the Nix sandbox.
-
-diff --git a/tests/unit/chown_test.ts b/tests/unit/chown_test.ts
-index 99e7dd4..a343122 100644
---- a/tests/unit/chown_test.ts
-+++ b/tests/unit/chown_test.ts
-@@ -69,7 +69,7 @@ Deno.test(
- );
- 
- Deno.test(
--  { permissions: { write: true }, ignore: Deno.build.os == "windows" },
-+  { permissions: { write: true }, ignore: Deno.build.os == "windows" || Deno.build.os === "linux" },
-   function chownSyncPermissionDenied() {
-     const dirPath = Deno.makeTempDirSync();
-     const filePath = dirPath + "/chown_test_file.txt";
-@@ -84,7 +84,7 @@ Deno.test(
- );
- 
- Deno.test(
--  { permissions: { write: true }, ignore: Deno.build.os == "windows" },
-+  { permissions: { write: true }, ignore: Deno.build.os == "windows" || Deno.build.os === "linux" },
-   async function chownPermissionDenied() {
-     const dirPath = await Deno.makeTempDir();
-     const filePath = dirPath + "/chown_test_file.txt";
-diff --git a/tests/unit/command_test.ts b/tests/unit/command_test.ts
-index fa941df..9292864 100644
---- a/tests/unit/command_test.ts
-+++ b/tests/unit/command_test.ts
-@@ -755,7 +755,7 @@ Deno.test(
- Deno.test(
-   {
-     permissions: { run: true, read: true },
--    ignore: Deno.build.os === "windows",
-+    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
-   },
-   async function commandUid() {
-     const { stdout } = await new Deno.Command("id", {
-@@ -778,7 +778,7 @@ Deno.test(
- Deno.test(
-   {
-     permissions: { run: true, read: true },
--    ignore: Deno.build.os === "windows",
-+    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
-   },
-   function commandSyncUid() {
-     const { stdout } = new Deno.Command("id", {
-@@ -801,7 +801,7 @@ Deno.test(
- Deno.test(
-   {
-     permissions: { run: true, read: true },
--    ignore: Deno.build.os === "windows",
-+    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
-   },
-   async function commandGid() {
-     const { stdout } = await new Deno.Command("id", {
-@@ -824,7 +824,7 @@ Deno.test(
- Deno.test(
-   {
-     permissions: { run: true, read: true },
--    ignore: Deno.build.os === "windows",
-+    ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
-   },
-   function commandSyncGid() {
-     const { stdout } = new Deno.Command("id", {
-diff --git a/tests/unit_node/_fs/_fs_handle_test.ts b/tests/unit_node/_fs/_fs_handle_test.ts
-index 6bf37b6..3a4567f 100644
---- a/tests/unit_node/_fs/_fs_handle_test.ts
-+++ b/tests/unit_node/_fs/_fs_handle_test.ts
-@@ -276,7 +276,7 @@ Deno.test({
- 
- Deno.test({
-   name: "[node/fs filehandle.chown] Change owner of the file",
--  ignore: Deno.build.os === "windows",
-+  ignore: Deno.build.os === "windows" || Deno.build.os === "linux",
-   async fn() {
-     const fileHandle = await fs.open(testData);
- 
diff --git a/pkgs/by-name/de/deno/tests-replace-hardcoded-paths.patch b/pkgs/by-name/de/deno/tests-replace-hardcoded-paths.patch
deleted file mode 100644
index a636298f7688..000000000000
--- a/pkgs/by-name/de/deno/tests-replace-hardcoded-paths.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/tests/unit/serve_test.ts b/tests/unit/serve_test.ts
-index 6373fbb3a..2b43226f6 100644
---- a/tests/unit/serve_test.ts
-+++ b/tests/unit/serve_test.ts
-@@ -4218,7 +4218,7 @@ Deno.test(
-       },
-     );
-     await promise;
--    const e = await execCode3("/usr/bin/sh", [
-+    const e = await execCode3("sh", [
-       "-c",
-       `curl --stderr - -N --compressed --no-progress-meter http://localhost:${servePort}`,
-     ]);
-diff --git a/tests/unit_node/process_test.ts b/tests/unit_node/process_test.ts
-index fe6f43b3e..29916019a 100644
---- a/tests/unit_node/process_test.ts
-+++ b/tests/unit_node/process_test.ts
-@@ -509,7 +509,7 @@ Deno.test({
-     const scriptPath = "./testdata/process_stdin.ts";
-     const filePath = "./testdata/process_stdin_dummy.txt";
- 
--    const shell = Deno.build.os === "windows" ? "cmd.exe" : "/bin/sh";
-+    const shell = Deno.build.os === "windows" ? "cmd.exe" : "sh";
-     const cmd = `"${Deno.execPath()}" run ${scriptPath} < ${filePath}`;
-     const args = Deno.build.os === "windows" ? ["/d", "/c", cmd] : ["-c", cmd];
- 
-@@ -569,7 +569,7 @@ Deno.test({
-       listener.close();
-     });
- 
--    const shell = "/bin/bash";
-+    const shell = "bash";
-     const cmd =
-       `"${Deno.execPath()}" run ${scriptPath} < /dev/tcp/127.0.0.1/9000`;
-     const args = ["-c", cmd];
-@@ -620,7 +620,7 @@ Deno.test({
-     const scriptPath = "./testdata/process_stdin.ts";
-     const directoryPath = "./testdata/";
- 
--    const shell = "/bin/bash";
-+    const shell = "bash";
-     const cmd = `"${Deno.execPath()}" run ${scriptPath} < ${directoryPath}`;
-     const args = ["-c", cmd];
- 
