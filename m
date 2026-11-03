From: "Ryan1202" <ryan1202@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-switch: 3.16.5 -> 4.0.25
Date: Tue, 03 Nov 2026 05:50:03 +0000
Message-ID: <582555.patch.7f054a5bb85a@nixpkgs.nixlore.dev>
In-Reply-To: <582555@nixpkgs.nixlore.dev>
References: <582555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582555/commits/7f054a5bb85a7ea012d7b647ea0c5d190a0ffca7
X-GitHub-Login: Ryan1202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Nix store paths for tools invoked by the sandboxed Rust tests.
Provide update-desktop-database at runtime on Linux so the app can
register deep links.

Release notes: https://github.com/farion1231/cc-switch/releases/tag/v4.0.25

The version and dependency hashes were updated with nixpkgs-update.
Codex assisted with the packaging fixes and conflict resolution.
---
 pkgs/by-name/cc/cc-switch/package.nix | 32 +++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index a5b69997885b..9def501d3786 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -4,7 +4,9 @@
   rustPlatform,
   fetchFromGitHub,
 
+  coreutils,
   cargo-tauri,
+  desktop-file-utils,
   jq,
   makeBinaryWrapper,
   moreutils,
@@ -28,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cc-switch";
-  version = "3.16.5";
+  version = "4.0.25";
 
   __structuredAttrs = true;
 
@@ -36,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "farion1231";
     repo = "cc-switch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CrUoTfGAy+gi3gdcSlNyjwM2Rm4nahqDWdM6I9OQgPc=";
+    hash = "sha256-RSe/H51Wy42wNycK8jEauAQIzUfRHGzBX0taYdqNysk=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -47,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-Vs+/KLICqciF7dnC3iRH9TFzNCtXDgOkWFPLxdwA0rE=";
+    hash = "sha256-W6c/GNYB1LaYYzeq4McnIw88W2/76yMrx4pVOF8GtT8=";
   };
 
   postPatch = ''
@@ -69,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-gX32xCiVKHQ0BIIB9GyWHessIW30zbTcMZLtPJycxn8=";
+  cargoHash = "sha256-Aw6F+Rdc5Lk2X2sLf8d+Wskq+UOBAVMleB4GD0gtA24=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -110,6 +112,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # the previous cargo-only packaging already shipped this combination.
   tauriBuildFlags = [ "--ignore-version-mismatches" ];
 
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
+    )
+  '';
+
+  preCheck = ''
+    substituteInPlace \
+      src-tauri/src/services/mcp_connectivity/tests.rs \
+      src-tauri/src/session_manager/providers/mcode.rs \
+      src-tauri/src/commands/misc.rs \
+      --replace-warn '#!/bin/sh' '#!${stdenv.shell}' \
+      --replace-warn '/usr/bin/env' '${coreutils}/bin/env' \
+      --replace-warn '/bin/echo' '${coreutils}/bin/echo' \
+      --replace-warn 'Command::new("/bin/bash")' 'Command::new("${stdenv.shell}")' \
+      --replace-warn 'format!("{}:/usr/bin:/bin",' 'format!("{}:${lib.makeBinPath [ coreutils ]}:/usr/bin:/bin",'
+
+    substituteInPlace src-tauri/src/commands/misc.rs \
+      --replace-fail 'build_unix_launcher_script(&launch, "/bin/bash", None, &script, Some(&env_file))' 'build_unix_launcher_script(&launch, "${stdenv.shell}", None, &script, Some(&env_file))' \
+      --replace-fail ".replace(\"exec '/bin/bash'\", \"exit 0 #\")" ".replace(\"exec '${stdenv.shell}'\", \"exit 0 #\")"
+  '';
+
   # Proxy tests bind to local addresses
   __darwinAllowLocalNetworking = true;
 
