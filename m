From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sat, 27 Dec 2025 18:02:08 +0000
Message-ID: <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
In-Reply-To: <474608@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608/commits/d198c904b973aa743716880a213bcf4cf30a0688
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dash-mpd-cli 0.2.29 added experimental support for sandboxing using the
Landlock LSM on Linux. By default dash-mpd-cli allows read and execute
permissions for /lib, /usr, and any paths in $PATH and $LD_LIBRARY_PATH
[1]. This does not work as-is on Nix as the dynamic libraries used by
the runtime binaries (such as ffmpeg) do not live under /lib or /usr.
Instead, patch the dash-mpd-rs crate to allow /nix in the sandbox.

[1]: https://github.com/emarsden/dash-mpd-rs/blob/7d0ee20f5686a409e1c263c55fdd7832aca0c141/src/sandbox.rs#L44-L51
---
 .../da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch  | 14 ++++++++++++++
 pkgs/by-name/da/dash-mpd-cli/package.nix           | 14 +++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch

diff --git a/pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch b/pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch
new file mode 100644
index 000000000000..8e0568bee4fa
--- /dev/null
+++ b/pkgs/by-name/da/dash-mpd-cli/dash-mpd-rs-nix-sandbox.patch
@@ -0,0 +1,14 @@
+diff --git a/src/sandbox.rs b/src/sandbox.rs
+index df19776..990a550 100644
+--- a/src/sandbox.rs
++++ b/src/sandbox.rs
+@@ -143,8 +143,7 @@ pub fn restrict_thread(downloader: &DashDownloader) -> Result<(), DashMpdError>
+     rw_dirs.push(String::from(cwd.to_string_lossy()));
+     trace!("Sandbox: allowing r+w filesystem access to directories {rw_dirs:?}");
+     let mut rx_dirs = Vec::new();
+-    rx_dirs.push(String::from("/usr"));
+-    rx_dirs.push(String::from("/lib"));
++    rx_dirs.push(String::from("@storeDir@"));
+     // We need to add all the directories on the $PATH environment variable, because the default
+     // values of ffmpeg_location and so on are filenames without directory, so if they are in a
+     // non-standard directory we need to make that accessible.
diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index e1b9e49371df..edc49ca83290 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -8,18 +8,24 @@
   aws-lc,
   sqlite,
   zstd,
-  bento4,
   protobuf,
+  bento4,
   ffmpeg,
   gpac,
   libxslt,
   shaka-packager,
   nix-update-script,
+  replaceVars,
   runCommand,
   versionCheckHook,
 }:
 
 let
+  # Patch the dash-mpd crate to allow access to the Nix store in the sandbox.
+  dash-mpd-patch = replaceVars ./dash-mpd-rs-nix-sandbox.patch {
+    storeDir = builtins.storeDir;
+  };
+
   # dash-mpd-cli looks for a binary named `shaka-packager`, while
   # shaka-packager provides `packager`.
   shaka-packager-wrapped = runCommand "shaka-packager-wrapped" { } ''
@@ -42,6 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  postPatch = ''
+    patch -d $cargoDepsCopy/*/dash-mpd-* -i ${dash-mpd-patch} -p 1
+  '';
+
+  buildFeatures = lib.optionals stdenvNoCC.hostPlatform.isLinux [ "sandbox" ];
+
   # Needed for HTTP3 support (which is enabled by default):
   # https://github.com/emarsden/dash-mpd-cli/blob/2d53fa0c077ede18c9cee198903a7884e880d47a/.github/workflows/ci.yml#L5-L7
   env.RUSTFLAGS = "--cfg reqwest_unstable";
