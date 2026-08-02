From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] open-apple-macros: install plugin manifest
Date: Sun, 02 Aug 2026 19:15:46 +0000
Message-ID: <548520.patch.922a984f11ad@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/922a984f11adbba3490469d257fcb268fef31df1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/open-apple-macros/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
index 805b506db78c..6b815a919106 100644
--- a/pkgs/by-name/op/open-apple-macros/package.nix
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   fetchSwiftPMDeps,
+  jq,
   stdenv,
   swift,
   swiftpm,
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    jq
     swift
     swiftpm
   ];
@@ -33,18 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     # Put the plugin server at the expected location.
     ''
-      declare -a supportedPlugins=(
-        FoundationModels
-        SwiftUI
-      )
+      # Install the plugin manifest included in upstream's release tarballs
+      make build-info
+      install -Dm644 tmp/info/info.json "$out/share/open-apple-macros/info.json"
 
       mkdir -p "$out/libexec/swift"
       mv "$out/bin" "$out/libexec/swift/plugins"
 
       # Use stub libraries so that users need only specify the plugin path and plugin server.
       mkdir -p "$out/lib/swift/host/plugins"
-      for plugin in "''${supportedPlugins[@]}"; do
-        touch "$out/lib/swift/host/plugins/lib''${plugin}Macros${stdenv.hostPlatform.extensions.sharedLibrary}"
+      for plugin in $(jq -r '.plugins[]' tmp/info/info.json); do
+        touch "$out/lib/swift/host/plugins/lib''${plugin}${stdenv.hostPlatform.extensions.sharedLibrary}"
       done
     '';
 
