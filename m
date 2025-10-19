From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghostty: add wrapper for configuration file
Date: Sun, 19 Oct 2025 03:52:34 +0000
Message-ID: <453416.patch.95da5430b57f@nixpkgs.nixlore.dev>
In-Reply-To: <453416@nixpkgs.nixlore.dev>
References: <453416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453416/commits/95da5430b57f08f05d515a5e569efc55e3b77d4e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: linsui <36977733+linsui@users.noreply.github.com>
---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/gh/ghostty/package.nix  | 29 ++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 4862081c6529..80828369e459 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -290,6 +290,8 @@
 - `sftpman` has been updated to version 2, a rewrite in Rust which is mostly backward compatible but does include some changes to the CLI.
   For more information, [check the project's README](https://github.com/spantaleev/sftpman-rs#is-sftpman-v2-compatible-with-sftpman-v1).
 
+- `ghostty` now supports a `settings` override option. This is meant to be an attribute set mapping to [Ghostty's native configuration](https://ghostty.org/docs/config).
+
 - The `clickhouse` package now track the stable upstream version per [upstream's
   recommendation](https://clickhouse.com/docs/faq/operations/production). Users
   can continue to use the `clickhouse-lts` package if desired.
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 8a56b16679c6..fc29287b9f75 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  formats,
   ghostty-unwrapped,
+  ghostty,
   makeBinaryWrapper,
   symlinkJoin,
   versionCheckHook,
   wrapGAppsHook4,
+  settings ? { },
 }:
 
 symlinkJoin rec {
@@ -18,11 +21,18 @@ symlinkJoin rec {
     wrapGAppsHook4
   ];
 
+  makeWrapperArgs = lib.optionals (settings != { }) [
+    "--add-flags"
+    "--config-file=${passthru.configurationFile}"
+  ];
+
   versionCheckProgramArg = [ "--version" ];
 
   postBuild = ''
-    wrapGAppsHook
+    concatTo makeWrapperArgsArray makeWrapperArgs gappsWrapperArgs
+    wrapProgram $out/bin/ghostty "''${makeWrapperArgsArray[@]}"
     versionCheckHook
+    $out/bin/ghostty +validate-config
   ''
   # Link back to the unwrapped package's split outputs
   + lib.concatLines (
@@ -32,8 +42,23 @@ symlinkJoin rec {
   passthru = {
     unwrapped = ghostty-unwrapped;
 
-    inherit (passthru.unwrapped) tests;
+    configurationFileFormat = formats.keyValue {
+      listsAsDuplicateKeys = true;
+      mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+    };
+
+    tests = lib.recursiveUpdate passthru.unwrapped.tests {
+      wrapper = ghostty.override {
+        settings = {
+          theme = "Gruvbox Dark";
+        };
+      };
+    };
+
     updateScript = ./update.nu;
+  }
+  // lib.optionalAttrs (settings != { }) {
+    configurationFile = passthru.configurationFileFormat.generate "ghostty-config" settings;
   };
 
   meta = {
