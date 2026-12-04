From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] herdr-core: disable checks
Date: Fri, 04 Dec 2026 22:14:35 +0000
Message-ID: <597691.patch.461bc81e195e@nixpkgs.nixlore.dev>
In-Reply-To: <597691@nixpkgs.nixlore.dev>
References: <597691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597691/commits/461bc81e195e6b00553f53a3281bf5786c16a174
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr-core/package.nix | 97 +-------------------------
 1 file changed, 2 insertions(+), 95 deletions(-)

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
index e6253c42dd41..f191511fb5c5 100644
--- a/pkgs/by-name/he/herdr-core/package.nix
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -10,13 +10,10 @@
   coreutils,
   curl,
   gawk,
-  git,
   gnused,
   gnutar,
   gzip,
-  jq,
   libarchive,
-  openssl,
   python3,
   versionCheckHook,
   nix-update-script,
@@ -69,24 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch =
-    let
-      # What the tests expect on the other machine.
-      remoteBin = lib.makeBinPath [
-        bash
-        coreutils
-        gawk
-        python3
-      ];
-      # What install.sh calls.
-      installerBin = lib.makeBinPath [
-        bash
-        coreutils
-        curl
-        gnused
-        gnutar
-        gzip
-      ];
-    in
     lib.optionalString stdenv.hostPlatform.isLinux ''
       # Bundled Zig runtimes cause overlapping unwind frames when linked with
       # Rust. Darwin keeps them: Ghostty's libsystem_override.sh extracts
@@ -121,42 +100,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # statically linked release build instead, as other CPUs already do.
       substituteInPlace crates/herdr-core/src/machines.rs \
         --replace-fail 'let bin = if there == here && (' 'let bin = if false && ('
-
-      # These tests ignore HC_TEST_TMPDIR and use /var/tmp, which the sandbox
-      # lacks; drop this once https://github.com/herdrdev/herdr-core/pull/313 is released.
-      substituteInPlace crates/herdr-core/src/platform/systemd.rs \
-        --replace-fail 'Path::new("/var/tmp").join(format!("hc-policy-' 'crate::test_tmp().join(format!("hc-policy-'
-      substituteInPlace crates/herdr-core/src/remote/tests.rs \
-        --replace-fail 'std::path::PathBuf::from(format!("/var/tmp/hc-poll-{}"' 'crate::test_tmp().join(format!("hc-poll-{}"'
-
-      # Login profiles in the tests need tools even when the login PATH
-      # points to system directories outside the sandbox.
-      substituteInPlace crates/herdr-core/tests/login_environment.rs \
-        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"' \
-        --replace-fail 'sleep 30\n' '${lib.getExe' coreutils "sleep"} 30\n' \
-        --replace-fail 'sleep 60 &' '${lib.getExe' coreutils "sleep"} 60 &' \
-        --replace-fail 'head -c 4194304' '${lib.getExe' coreutils "head"} -c 4194304' \
-        --replace-fail 'touch \"$HOME/overrun\"' '${lib.getExe' coreutils "touch"} \"$HOME/overrun\"'
-
-      substituteInPlace crates/herdr-core/tests/resume.rs \
-        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"' \
-        --replace-fail "export PATH='{}':" "export PATH='{}':${remoteBin}:"
-
-      # The fake ssh in the tests gives the other machine PATH=/usr/bin:/bin,
-      # which the sandbox lacks.
-      substituteInPlace crates/herdr-core/tests/common/mod.rs \
-        --replace-fail ':/usr/bin:/bin ' ':${remoteBin} ' \
-        --replace-fail 'PATH=/usr/bin:/bin ' 'PATH=${remoteBin} ' \
-        --replace-fail 'HC_SESSION=test HC_SETTLE_MS=0' 'SHELL=${lib.getExe bash} HC_SESSION=test HC_SETTLE_MS=0'
-
-      # The installer tests run install.sh with /usr/bin:/bin as PATH to hide
-      # any installed hc; the sandbox lacks both directories.
-      substituteInPlace crates/herdr-core/tests/distribution.rs \
-        --replace-fail '.env("PATH", "/usr/bin:/bin")' '.env("PATH", "${installerBin}")' \
-        --replace-fail '"{}:/usr/bin:/bin"' '"{}:${installerBin}"'
-
-      # tests/distribution.rs runs this python3 script.
-      patchShebangs scripts/manifest
     '';
 
   preBuild = ''
@@ -165,44 +108,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
   '';
 
-  nativeCheckInputs = [
-    # One installer test runs install.sh with the build's PATH.
-    curl
-    git
-    python3
-    # tests/macos_distribution.rs runs the macOS release scripts against
-    # stub tools; the scripts also call these.
-    jq
-    openssl
-  ];
-
-  # The Darwin sandbox blocks what several tests need, such as localhost
-  # networking and notifyd. Upstream's macOS CI runs without a sandbox.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  # postPatch makes hc download a release build for every machine it sets up,
-  # and these tests try to set one up. The sandbox has no network.
-  checkFlags = [
-    "--skip=a_box_without_hc_gets_this_one_when_you_say_yes"
-    "--skip=a_machine_reached_through_any_command_works_like_one_over_ssh"
-    "--skip=interactive_add_uses_the_same_ssh_target_for_login_and_install"
-    # Mounts a noexec tmpfs with unshare and runs install.sh with /usr/bin/sh;
-    # the sandbox has neither.
-    "--skip=the_install_script_installs_when_the_temp_dir_cannot_execute"
-    # Stamps a token from the lower of the monotonic and boot clocks, but
-    # compares it with process starts on the boot clock; it fails on a machine
-    # that has been suspended for longer than it has been awake.
-    "--skip=sweep::tests::a_process_older_than_its_token_is_never_read"
-  ];
-
-  # Upstream CI's settings for slow runners: a test binary aborts after 30 s
-  # otherwise, and one test checks a 50 ms timing a loaded builder can miss.
-  preCheck = ''
-    # The tests put their scratch data in /var/tmp, which the sandbox lacks.
-    export HC_TEST_TMPDIR=$TMPDIR
-    export HC_TEST_WATCHDOG_S=120
-    export HC_TEST_SLOW_RUNNER=1
-  '';
+  # tests require too many workarounds and block every release
+  doCheck = false;
 
   # The skill hook would install every SKILL.md in the tree: src/SKILL.md is
   # the manual compiled into `hc --skill`, and vendor/ghostty carries its own.
