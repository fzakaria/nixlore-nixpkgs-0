From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.10.10 -> 0.10.11
Date: Tue, 10 Nov 2026 10:28:37 +0000
Message-ID: <586034.patch.e116c8c84b09@nixpkgs.nixlore.dev>
In-Reply-To: <586034@nixpkgs.nixlore.dev>
References: <586034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586034/commits/e116c8c84b09fa9fdab67ac9eee3dfdcf9a62a6b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix       | 17 +++++++++++++----
 pkgs/by-name/cl/clash-rs/skip-npm-ci.patch | 21 ++++++++++-----------
 2 files changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index d7e1cf5d2365..9811825ea94f 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
+  sqlite,
+  zstd,
   protobuf,
   versionCheckHook,
   cmake,
@@ -13,13 +16,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.10.10";
+  version = "0.10.11";
 
   src = fetchFromGitHub {
     owner = "Watfaq-legacy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RmxAi+0tgCAubwUTWv9w77yBdeIoEvYVxxyeHAe4Nbo=";
+    hash = "sha256-kGJ06U4Z7CETt0BI9JswEzYEPnSbt4oQH/n13anfvSc=";
   };
 
   patches = [
@@ -27,13 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./skip-npm-ci.patch
   ];
 
-  cargoHash = "sha256-lJh/m6Ibgny1qFeeo3SDFJWXbZ/BX12/LX/m6g6RJZE=";
+  cargoHash = "sha256-adYPPjMaA4RmcbKm3PyPn3mO7zgfiVx1w3E3tRzACs4=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
-    hash = "sha256-WZjV7wcuQKCfe9aRN06wuId2Ql9wLB97e1SOCeLMIKo=";
+    hash = "sha256-HdM2VyRBSDlTZiJ1iuclgdtAqAJiBbTTgioqnt7cdrM=";
   };
 
   npmRoot = "clash-dashboard";
@@ -46,6 +49,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     npmHooks.npmConfigHook
   ];
 
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
   nativeInstallCheckInputs = [
     protobuf
     versionCheckHook
diff --git a/pkgs/by-name/cl/clash-rs/skip-npm-ci.patch b/pkgs/by-name/cl/clash-rs/skip-npm-ci.patch
index cb148e9bb9df..ca831abfef58 100644
--- a/pkgs/by-name/cl/clash-rs/skip-npm-ci.patch
+++ b/pkgs/by-name/cl/clash-rs/skip-npm-ci.patch
@@ -1,16 +1,19 @@
-diff --git a/clash-lib/build.rs b/clash-lib/build.rs
-index e8c8d44..adf9a74 100644
 --- a/clash-lib/build.rs
 +++ b/clash-lib/build.rs
-@@ -81,25 +81,11 @@ fn build_dashboard() -> anyhow::Result<()> {
+@@ -93,26 +93,12 @@
      // On Windows npm is a .cmd script, not a binary.
      let npm = if cfg!(windows) { "npm.cmd" } else { "npm" };
-
+ 
 -    // Use /tmp for the npm cache so that non-root users inside cross containers
 -    // (which run as UID 1001) are not blocked by a root-owned /.npm directory
 -    // that the nodesource pre-build step may have created.
 -    let npm_cache = std::env::temp_dir().join("npm-cache");
--
++    // Use npm_config_cache from the environment if available (Nix),
++    // otherwise fall back to /tmp for the npm cache.
++    let npm_cache = std::env::var_os("npm_config_cache")
++        .map(std::path::PathBuf::from)
++        .unwrap_or_else(|| std::env::temp_dir().join("npm-cache"));
+ 
 -    // Run `npm ci` to install dependencies (no-op if already up to date).
 -    let status = match std::process::Command::new(npm)
 -        .args(["ci", "--prefer-offline", "--cache"])
@@ -25,11 +28,7 @@ index e8c8d44..adf9a74 100644
 -    };
 -
 -    anyhow::ensure!(status.success(), "`npm ci` failed with status {status}");
-+    // Use npm_config_cache from the environment if available (Nix),
-+    // otherwise fall back to /tmp for the npm cache.
-+    let npm_cache = std::env::var_os("npm_config_cache")
-+        .map(std::path::PathBuf::from)
-+        .unwrap_or_else(|| std::env::temp_dir().join("npm-cache"));
-
+-
      // Run `npm run build`.
      let status = std::process::Command::new(npm)
+         .args(["run", "build"])
