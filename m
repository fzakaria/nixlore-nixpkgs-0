From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Thu, 03 Dec 2026 00:13:35 +0000
Message-ID: <596864.patch.14ebb885b7ca@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864/commits/14ebb885b7ca77cd3634c671cc8ff08172432d55
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cargo-tauri/package.nix               |  9 ++++++---
 .../ca/cargo-tauri/skip-gst-plugin-download.patch     | 11 +++++++++++
 pkgs/by-name/ca/cargo-tauri/test-app.nix              |  2 +-
 3 files changed, 18 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 0a949058639c..4d8f04b1f72f 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri";
-  version = "2.12.6";
+  version = "2.13.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tauri-apps";
     repo = "tauri";
     tag = "tauri-cli-v${finalAttrs.version}";
-    hash = "sha256-GPmPwKloggoRL38BS1GVgkzsSG95zgmGPcJFnstR63s=";
+    hash = "sha256-OgAh85bNkWsMDNT6beI7Ko7htviKl8BjucYrot83kqQ=";
   };
 
-  cargoHash = "sha256-gJyKD3SZUwv/sk3VFr9wkjzcaSkm0xV3mwzIBhrS8hY=";
+  cargoHash = "sha256-4B9Z9TrhONuFwPKVOAk3irb9sE0J5mJ6lpFrHTxucq8=";
 
   __darwinAllowLocalNetworking = true;
 
@@ -51,6 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   patches = [
     ./skip-icon-macos.patch
+    # Linux bundles would download a prebuilt asset:// GStreamer plugin; apps get
+    # nixpkgs' build of it through the hook's wrapper instead.
+    ./skip-gst-plugin-download.patch
   ];
 
   cargoBuildFlags = [
diff --git a/pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch b/pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch
new file mode 100644
index 000000000000..4387ff53248e
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-tauri/skip-gst-plugin-download.patch
@@ -0,0 +1,11 @@
+--- a/crates/tauri-bundler/src/bundle/linux/gst_plugin.rs
++++ b/crates/tauri-bundler/src/bundle/linux/gst_plugin.rs
+@@ -74,6 +74,8 @@
+ ///
+ /// Same as [`download`] for callers that don't have bundler [`Settings`].
+ pub fn download_for_target(target: &str, tools_path: &Path) -> crate::Result<Option<PathBuf>> {
++  // nixpkgs' build of the plugin comes from the hook's wrapper instead.
++  return Ok(None);
+   let (arch, hash) = if target.starts_with("x86_64") {
+     ("x86_64", PLUGIN_SHA256_X86_64)
+   } else if target.starts_with("aarch64") {
diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
index d770fdabc04b..e1e17cc1cc42 100644
--- a/pkgs/by-name/ca/cargo-tauri/test-app.nix
+++ b/pkgs/by-name/ca/cargo-tauri/test-app.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm = pnpm_10;
 
     fetcherVersion = 4;
-    hash = "sha256-m7haAF5ZIYG5NfsPwtzVF6Z83h/I4uT0YhNBk4ZXdpo=";
+    hash = "sha256-5FqNTtf/i9dLeFyrOT9PJss3ON0cCC67Hnj9zHeDXeE=";
   };
 
   nativeBuildInputs = [
