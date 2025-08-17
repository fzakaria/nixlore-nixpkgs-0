From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone-ui: 1.0.4 -> 1.7.1
Date: Sun, 17 Aug 2025 17:43:02 +0000
Message-ID: <434516.patch.931b59fd50f4@nixpkgs.nixlore.dev>
In-Reply-To: <434516@nixpkgs.nixlore.dev>
References: <434516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434516/commits/931b59fd50f408c83e9d556b1c7304df4041ef76
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rclone-ui/rclone-ui/compare/v1.0.4...v1.7.1
Changelog: https://github.com/rclone-ui/rclone-ui/releases/tag/v1.7.1
---
 pkgs/by-name/rc/rclone-ui/package.nix          |  9 +++++----
 pkgs/by-name/rc/rclone-ui/remove_updater.patch | 16 +++++++++-------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index 55c7e1aacddd..703e3bb5f1bd 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -20,26 +20,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rclone-ui";
-  version = "1.0.4";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "rclone-ui";
     repo = "rclone-ui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KTi/vCHiZVRAmQAiVXSWHCTTv1NnsvM5UZg8cpuFbRQ=";
+    hash = "sha256-Rc3otUWcwzEjwDEe1NwWjqjlFK5/b59oKDOUzvvea00=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     forceGitDeps = true;
-    hash = "sha256-18QkqqYS1kGY701FbFBHLvr5WBkJzxFgR9VMnydeelY=";
+    hash = "sha256-Rj0iv0TxOTnxpiHhA4gu2d9hdm3lhslZYvx4Jx1jmeU=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-o21of2eS2KZtg1U1E6RwdaA8jGhEVzg7HkgOv1k5wxI=";
+  cargoHash = "sha256-OG0raNHwukMJkIlsmVvHVJ30FMhpxKeYjuyi6Clm104=";
 
   # Disable tauri bundle updater, can be removed when #389107 is merged
   patches = [ ./remove_updater.patch ];
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Cross-platform desktop GUI for rclone & S3";
     homepage = "https://github.com/rclone-ui/rclone-ui";
+    downloadPage = "https://github.com/rclone-ui/rclone-ui";
     changelog = "https://github.com/rclone-ui/rclone-ui/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ genga898 ];
diff --git a/pkgs/by-name/rc/rclone-ui/remove_updater.patch b/pkgs/by-name/rc/rclone-ui/remove_updater.patch
index 398ba86b2bc8..4dd542283795 100644
--- a/pkgs/by-name/rc/rclone-ui/remove_updater.patch
+++ b/pkgs/by-name/rc/rclone-ui/remove_updater.patch
@@ -1,23 +1,23 @@
 diff --git a/src-tauri/src/lib.rs b/src-tauri/src/lib.rs
-index 001faa3..2d7ae0c 100644
+index 04ea191..72d178d 100644
 --- a/src-tauri/src/lib.rs
 +++ b/src-tauri/src/lib.rs
-@@ -82,7 +82,6 @@ pub fn run() {
-     let _guard = minidump::init(&client);
+@@ -83,7 +83,6 @@ pub fn run() {
  	
      let mut app = tauri::Builder::default()
+         .plugin(tauri_plugin_clipboard_manager::init())
 -        .plugin(tauri_plugin_updater::Builder::new().build())
          .plugin(tauri_plugin_os::init())
          .plugin(tauri_plugin_notification::init())
          .plugin(tauri_plugin_process::init())
 diff --git a/src-tauri/tauri.conf.json b/src-tauri/tauri.conf.json
-index 4f9df22..58d6c06 100644
+index 8b1c89f..1705861 100644
 --- a/src-tauri/tauri.conf.json
 +++ b/src-tauri/tauri.conf.json
-@@ -86,14 +86,9 @@
+@@ -86,16 +86,9 @@
                  "installMode": "both"
              },
-             "signCommand": "trusted-signing-cli %1 -e https://eus.codesigning.azure.net -a sign-1 -c Sign1"
+             "signCommand": "trusted-signing-cli -e https://eus.codesigning.azure.net -a sign-1 -c Sign1 -d Rclone %1"
 -        },
 -        "createUpdaterArtifacts": true
 +        }
@@ -25,7 +25,9 @@ index 4f9df22..58d6c06 100644
      "plugins": {
 -        "updater": {
 -            "pubkey": "dW50cnVzdGVkIGNvbW1lbnQ6IG1pbmlzaWduIHB1YmxpYyBrZXk6IDIyNDFENEZGNjFDNTBGOEYKUldTUEQ4VmgvOVJCSWhVZmw0enhmcW1kWFk3TS9mMzBDRjVEZWdxKzQ5ZmRhTlYvT2gvdFNMbE8K",
--            "endpoints": ["https://github.com/FTCHD/rclone-ui/releases/latest/download/latest.json"]
+-            "endpoints": [
+-                "https://github.com/rclone-ui/rclone-ui/releases/latest/download/latest.json"
+-            ]
 -        },
          "fs": {
              "requireLiteralLeadingDot": false
