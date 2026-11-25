From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ghostunnel: add a flag to allow reads under landlock
Date: Wed, 25 Nov 2026 18:29:29 +0000
Message-ID: <593212.patch.e69e0a73179d@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/e69e0a73179d263358639f54b291e071f5f25e83
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghostunnel's landlock sandbox keeps /etc readable for the trust store,
hosts and nsswitch.conf. On NixOS these are symlinks into the store, and
landlock checks the target, so the default trust store fails to load
with EACCES.

The paths to allow differ per deployment, so it is opt-in.
(E.g. Nix on traditional Linux may not need ghostunnel to read the store.)
Without the flag, the sandbox is the same as upstream's.

Ghostunnel has no option of its own for extra paths: the extraRWPaths
hook is filled only by coverage builds, and the SSL_CERT_FILE and
SSL_CERT_DIR rules cover certificates only.

I would have liked to prevent listing the store, but denying readdir
means a certificate directory can't be read.
And since landlock does not have wildcards or exceptions that make
listing *below* store paths work, we're basically forced to allow
reading the whole store.

Execute is not needed because these rules do not have the clunky
permission bits heritage, and we don't want to run any executables.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 .../gh/ghostunnel/landlock-allow-read.patch   | 39 +++++++++++++++++++
 pkgs/by-name/gh/ghostunnel/package.nix        | 14 +++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostunnel/landlock-allow-read.patch

diff --git a/pkgs/by-name/gh/ghostunnel/landlock-allow-read.patch b/pkgs/by-name/gh/ghostunnel/landlock-allow-read.patch
new file mode 100644
index 000000000000..7669e61fc8a2
--- /dev/null
+++ b/pkgs/by-name/gh/ghostunnel/landlock-allow-read.patch
@@ -0,0 +1,39 @@
+diff --git a/landlock_linux.go b/landlock_linux.go
+index 82229d6..9191986 100644
+--- a/landlock_linux.go
++++ b/landlock_linux.go
+@@ -83,6 +83,12 @@ func setupLandlock() error {
+ 		fsRules = append(fsRules, landlock.RODirs(path).IgnoreIfMissing())
+ 	}
+ 
++	// Extra read-only paths from --landlock-allow-read, for example the
++	// targets of symlinks in /etc.
++	for _, path := range *landlockAllowRead {
++		fsRules = append(fsRules, landlock.PathAccess(llsys.AccessFSReadFile|llsys.AccessFSReadDir, path))
++	}
++
+ 	// When ACME is enabled, certmagic persists certificates and keys to
+ 	// $XDG_DATA_HOME/certmagic (defaulting to $HOME/.local/share/certmagic).
+ 	// Grant RW on the parent dir so certmagic can create and populate the
+diff --git a/main.go b/main.go
+index 31543c4..b46bbf3 100644
+--- a/main.go
++++ b/main.go
+@@ -68,6 +68,8 @@ var (
+ 	disableLandlock      *bool   //nolint:unused
+ )
+ 
++var landlockAllowRead *[]string //nolint:unused
++
+ // Main flags (always supported)
+ var (
+ 	app = kingpin.New("ghostunnel", "A simple TLS proxy with mutual authentication for securing non-TLS services.")
+@@ -189,6 +191,8 @@ func init() {
+ 
+ 		// Flag to disable use of landlock if necessary. Note that landlock is automatically disabled when PKCS#11 is used.
+ 		disableLandlock = app.Flag("disable-landlock", "Disable the best-effort landlock sandboxing.").Bool()
++
++		landlockAllowRead = app.Flag("landlock-allow-read", "Allow the landlock sandbox to read files and list directories in the given directory and below it (can be repeated).").PlaceHolder("DIR").Strings()
+ 	}
+ 
+ 	// Aliases for flags that were renamed to be backwards-compatible
diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 210a2f053bda..797c95fdb16a 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -20,6 +20,13 @@ buildGo127Module (finalAttrs: {
 
   deleteVendor = true;
 
+  patches = [
+    # A flag for extra paths in the landlock sandbox.
+    # Needed for config files in the store, for instance.
+    # Not offered upstream yet.
+    ./landlock-allow-read.patch
+  ];
+
   checkFlags = [
     # These tests don't exist for Linux, and on Darwin they attempt to use the macOS Keychain
     # which doesn't work from a nix build. Presumably other platform implementations of the
@@ -48,6 +55,13 @@ buildGo127Module (finalAttrs: {
 
   meta = {
     description = "TLS proxy with mutual authentication support for securing non-TLS backend applications";
+    longDescription = ''
+      On Linux, ghostunnel restricts itself with a landlock sandbox. The
+      Nixpkgs build adds a `--landlock-allow-read` flag, which lets the sandbox
+      read files and list directories in a further path. On NixOS, many paths
+      in /etc are symlinks into the Nix store, so run ghostunnel with
+      `--landlock-allow-read=/nix/store` there.
+    '';
     homepage = "https://github.com/ghostunnel/ghostunnel#readme";
     changelog = "https://github.com/ghostunnel/ghostunnel/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
