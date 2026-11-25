From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ghostunnel: add a flag to require landlock
Date: Wed, 25 Nov 2026 18:29:30 +0000
Message-ID: <593212.patch.803a58820b6a@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/803a58820b6ac640efc900c418b621db06538b00
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch it so that new flag `--require-landlock` makes it fail safe
instead of fail open.

A mistyped --landlock-allow-read would be enough to remove landlock
protection.

The flag makes the related choices explicit too. It conflicts with
--disable-landlock, and with PKCS#11, which skips landlock. A kernel
without landlock is an error, and without the flag a warning, where
upstream logs only a note about network rules.

A kernel below ABI 6 leaves some restrictions out but still applies
the rest, so ghostunnel runs and logs a warning, also without the flag.
Refusing to start there would take that defence from systems on older
LTS kernels.
The warning uses ABI 5 on a kernel without the fix for the signal
scoping bug, because go-landlock does the same.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 pkgs/by-name/gh/ghostunnel/package.nix        | 49 ++++++++++-
 .../gh/ghostunnel/require-landlock.patch      | 82 +++++++++++++++++++
 2 files changed, 130 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gh/ghostunnel/require-landlock.patch

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 797c95fdb16a..cfc2fbecff46 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  stdenv,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -25,6 +26,10 @@ buildGo127Module (finalAttrs: {
     # Needed for config files in the store, for instance.
     # Not offered upstream yet.
     ./landlock-allow-read.patch
+    # A flag to exit when the landlock sandbox cannot be set up, where
+    # upstream logs a warning and runs without it.
+    # Not offered upstream yet.
+    ./require-landlock.patch
   ];
 
   checkFlags = [
@@ -38,6 +43,44 @@ buildGo127Module (finalAttrs: {
     "-skip=^TestACMEInitialIssuance"
   ];
 
+  # The flags are Linux-only, like the sandbox.
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+  # With --require-landlock, ghostunnel must exit when it would run without
+  # the sandbox: with --disable-landlock, with PKCS#11, or when the setup
+  # fails, here because of a bad --landlock-allow-read.
+  installCheckPhase = ''
+    runHook preInstallCheck
+    last_error() {
+      local output
+      if output=$($out/bin/ghostunnel --require-landlock "$@" server --listen localhost:8443 --target localhost:8080 --disable-authentication 2>&1); then
+        echo "ghostunnel did not exit with an error: $*"
+        exit 1
+      fi
+      echo "''${output##*$'\n'}"
+    }
+    expect() {
+      local actual
+      actual=$(last_error "''${@:2}")
+      if [[ $actual != "$1" ]]; then
+        echo "expected: $1"
+        echo "actual: $actual"
+        exit 1
+      fi
+    }
+    expect "error: --require-landlock conflicts with --disable-landlock" --disable-landlock
+    # ghostunnel checks the conflict before it loads the module.
+    touch "$TMPDIR/empty.so"
+    expect "error: --require-landlock conflicts with pkcs11, which skips landlock" --pkcs11-module="$TMPDIR/empty.so"
+    if [[ $(last_error --landlock-allow-read="$TMPDIR") == "error: unable to set up landlock: kernel does not support landlock: "* ]]; then
+      echo "skipping the checks that need landlock, because the build kernel does not support it"
+    else
+      touch "$TMPDIR/not-a-dir"
+      expect "error: unable to set up landlock: populating ruleset for \"$TMPDIR/not-a-dir\" with access {read_file,read_dir}: landlock_add_rule: inconsistent access rights (using directory access rights on a regular file?): invalid argument" --landlock-allow-read="$TMPDIR/not-a-dir"
+      expect "error: unable to set up landlock: populating ruleset for \"$TMPDIR/missing\" with access {read_file,read_dir}: open: no such file or directory" --landlock-allow-read="$TMPDIR/missing"
+    fi
+    runHook postInstallCheck
+  '';
+
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
     nixos-no-nscd = nixosTests.ghostunnel-no-nscd;
@@ -60,7 +103,11 @@ buildGo127Module (finalAttrs: {
       Nixpkgs build adds a `--landlock-allow-read` flag, which lets the sandbox
       read files and list directories in a further path. On NixOS, many paths
       in /etc are symlinks into the Nix store, so run ghostunnel with
-      `--landlock-allow-read=/nix/store` there.
+      `--landlock-allow-read=/nix/store` there. When ghostunnel cannot set up
+      the sandbox, for example because a `--landlock-allow-read` path is a file
+      or does not exist, it logs a warning and runs without the sandbox. The
+      Nixpkgs build adds a `--require-landlock` flag, which makes it exit
+      instead.
     '';
     homepage = "https://github.com/ghostunnel/ghostunnel#readme";
     changelog = "https://github.com/ghostunnel/ghostunnel/releases/tag/${finalAttrs.src.rev}";
diff --git a/pkgs/by-name/gh/ghostunnel/require-landlock.patch b/pkgs/by-name/gh/ghostunnel/require-landlock.patch
new file mode 100644
index 000000000000..7a2e31aed91d
--- /dev/null
+++ b/pkgs/by-name/gh/ghostunnel/require-landlock.patch
@@ -0,0 +1,82 @@
+diff --git a/landlock_linux.go b/landlock_linux.go
+index 9191986..03c024b 100644
+--- a/landlock_linux.go
++++ b/landlock_linux.go
+@@ -233,6 +233,30 @@ func setupLandlock() error {
+ 		logger.Printf("note: kernel does not support landlock net rules, sandboxing will be limited")
+ 	}
+ 
++	// A kernel without landlock gives no sandbox at all.
++	if err != nil {
++		if *requireLandlock {
++			return fmt.Errorf("kernel does not support landlock: %w", err)
++		}
++		logger.Printf("warning: kernel does not support landlock, running without the sandbox: %v", err)
++		abiVersion = 0
++	}
++
++	// go-landlock uses ABI 5 on a kernel with ABI 6 or later that lacks the
++	// fix for the signal scoping bug, so the warning below uses it too.
++	if abiVersion >= 6 {
++		errata, errataErr := llsys.LandlockGetErrata()
++		if errataErr != nil || errata&0x2 == 0 {
++			abiVersion = 5
++		}
++	}
++
++	// Below ABI 6, the sandbox lacks some restrictions but still limits the
++	// process, so this is a warning, also with --require-landlock.
++	if abiVersion >= 1 && abiVersion < 6 {
++		logger.Printf("warning: the landlock sandbox is incomplete, because the kernel provides ABI %d; ABI 6 or later provides all restrictions that ghostunnel requests", abiVersion)
++	}
++
+ 	// Enable best-effort mode: If the kernel doesn't support ABI v8, then go-landlock
+ 	// will enforce as much as possible given the ABI version that *is* available. Note
+ 	// that normally no error will be returned in best-effort mode, but we capture and
+diff --git a/main.go b/main.go
+index b46bbf3..5e8059b 100644
+--- a/main.go
++++ b/main.go
+@@ -70,6 +70,8 @@ var (
+ 
+ var landlockAllowRead *[]string //nolint:unused
+ 
++var requireLandlock *bool //nolint:unused
++
+ // Main flags (always supported)
+ var (
+ 	app = kingpin.New("ghostunnel", "A simple TLS proxy with mutual authentication for securing non-TLS services.")
+@@ -193,6 +195,8 @@ func init() {
+ 		disableLandlock = app.Flag("disable-landlock", "Disable the best-effort landlock sandboxing.").Bool()
+ 
+ 		landlockAllowRead = app.Flag("landlock-allow-read", "Allow the landlock sandbox to read files and list directories in the given directory and below it (can be repeated).").PlaceHolder("DIR").Strings()
++
++		requireLandlock = app.Flag("require-landlock", "Exit if the landlock sandbox cannot be set up, instead of running without it.").Bool()
+ 	}
+ 
+ 	// Aliases for flags that were renamed to be backwards-compatible
+@@ -686,7 +690,14 @@ func run(args []string) error {
+ 	// Landlock
+ 	pkcs11Enabled := pkcs11Module != nil && *pkcs11Module != ""
+ 	hasLandlock := runtime.GOOS == "linux" && !*disableLandlock
++	landlockRequired := runtime.GOOS == "linux" && *requireLandlock
+ 
++	if landlockRequired && !hasLandlock {
++		return errors.New("--require-landlock conflicts with --disable-landlock")
++	}
++	if landlockRequired && pkcs11Enabled {
++		return errors.New("--require-landlock conflicts with pkcs11, which skips landlock")
++	}
+ 	if pkcs11Enabled && hasLandlock {
+ 		logger.Printf("note: using pkcs11, skipping landlock setup (landlock is not compatible with pkcs11)")
+ 	}
+@@ -698,6 +709,9 @@ func run(args []string) error {
+ 		// We may change this in a future version of Ghostunnel as we get more
+ 		// comfortable with Landlock.
+ 		err := setupLandlock()
++		if err != nil && landlockRequired {
++			return fmt.Errorf("unable to set up landlock: %w", err)
++		}
+ 		if err != nil {
+ 			logger.Printf("warning: unable to set up landlock: %v", err)
+ 		}
