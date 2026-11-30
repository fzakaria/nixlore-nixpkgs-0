From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] herdr-core: 0.1.20 -> 0.1.22
Date: Mon, 30 Nov 2026 13:11:37 +0000
Message-ID: <595558.patch.025188dbb2bd@nixpkgs.nixlore.dev>
In-Reply-To: <595558@nixpkgs.nixlore.dev>
References: <595558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595558/commits/025188dbb2bdd888949a99459c53941dc4f800b0
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/herdrdev/herdr-core/releases/tag/v0.1.22

Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/he/herdr-core/package.nix | 39 ++++++++++++++++++--------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
index da756b389dae..f5694acc1f08 100644
--- a/pkgs/by-name/he/herdr-core/package.nix
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-core";
-  version = "0.1.20";
+  version = "0.1.22";
 
   __structuredAttrs = true;
 
@@ -32,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-core";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-YzKVuMPt8CPns3q+1gnD6AcoDhuuqeh5zNMOq79aZ0o=";
+    hash = "sha256-di4jTvmZrMnXCMBli18HCAAKmC23VaydWL1to87y2Ms=";
   };
 
-  cargoHash = "sha256-v+0gGNHJX1tWTBBg4F5kUeu7QHHG9A+0ZagvpiIeQeE=";
+  cargoHash = "sha256-TeKSnj/87ABBPpiiU52p1XCTzkq0KueGSS4UJzdDbmY=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -114,6 +114,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail 'run("sha256sum"' 'run("${lib.getExe' coreutils "sha256sum"}"' \
         --replace-fail '_ => "tar".into()' '_ => "${lib.getExe' libarchive "bsdtar"}".into()'
 
+      # A first start over SSH reads the login environment by having the
+      # login shell run /usr/bin/env, which the sandbox lacks.
+      substituteInPlace crates/herdr-core/src/platform/linux_login.rs \
+        --replace-fail '/usr/bin/env -0' '${lib.getExe' coreutils "env"} -0'
+
       # To set up a machine with the same OS and CPU, hc copies its own
       # binary there. This binary loads its libraries from /nix/store and
       # calls the tools pinned above, so the copy fails on any machine that
@@ -122,10 +127,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       substituteInPlace crates/herdr-core/src/machines.rs \
         --replace-fail 'let bin = if there == here && (' 'let bin = if false && ('
 
-      # The tests use /var/tmp, which the sandbox lacks.
-      for f in crates/herdr-core/{src/platform/systemd.rs,src/remote/tests.rs,src/runtime/tests.rs,src/viewers/tests.rs,tests/common/mod.rs,tests/m1.rs,tests/macos_distribution.rs}; do
-        substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
-      done
+      # These tests ignore HC_TEST_TMPDIR and use /var/tmp, which the sandbox
+      # lacks; drop this once https://github.com/herdrdev/herdr-core/pull/313 is released.
+      substituteInPlace crates/herdr-core/src/platform/systemd.rs \
+        --replace-fail 'Path::new("/var/tmp").join(format!("hc-policy-' 'crate::test_tmp().join(format!("hc-policy-'
+      substituteInPlace crates/herdr-core/src/remote/tests.rs \
+        --replace-fail 'std::path::PathBuf::from(format!("/var/tmp/hc-poll-{}"' 'crate::test_tmp().join(format!("hc-poll-{}"'
+
+      # The login environment tests use /bin/bash as the login shell.
+      substituteInPlace crates/herdr-core/tests/login_environment.rs \
+        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
 
       # The fake ssh in the tests gives the other machine PATH=/usr/bin:/bin,
       # which the sandbox lacks.
@@ -139,11 +150,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${installerBin}")' \
         --replace-fail '"{}:/usr/bin:/bin"' '"{}:${installerBin}"'
 
-      # The agent script in this test starts with #!/bin/bash, which the sandbox
-      # lacks; drop this once https://github.com/herdrdev/herdr-core/pull/229 is released.
-      substituteInPlace crates/herdr-core/tests/foreground.rs \
-        --replace-fail 'run(&s, &[&agent])' 'run(&s, &["bash", &agent])'
-
       # tests/distribution.rs runs this python3 script.
       patchShebangs scripts/manifest
     '';
@@ -175,11 +181,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=a_box_without_hc_gets_this_one_when_you_say_yes"
     "--skip=a_machine_reached_through_any_command_works_like_one_over_ssh"
     "--skip=interactive_add_uses_the_same_ssh_target_for_login_and_install"
+    # Mounts a noexec tmpfs with unshare and runs install.sh with /usr/bin/sh;
+    # the sandbox has neither.
+    "--skip=the_install_script_installs_when_the_temp_dir_cannot_execute"
+    # Stamps a token from the lower of the monotonic and boot clocks, but
+    # compares it with process starts on the boot clock; it fails on a machine
+    # that has been suspended for longer than it has been awake.
+    "--skip=sweep::tests::a_process_older_than_its_token_is_never_read"
   ];
 
   # Upstream CI's settings for slow runners: a test binary aborts after 30 s
   # otherwise, and one test checks a 50 ms timing a loaded builder can miss.
   preCheck = ''
+    # The tests put their scratch data in /var/tmp, which the sandbox lacks.
+    export HC_TEST_TMPDIR=$TMPDIR
     export HC_TEST_WATCHDOG_S=120
     export HC_TEST_SLOW_RUNNER=1
   '';
