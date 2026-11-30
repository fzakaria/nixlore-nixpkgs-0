From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] herdr-desktop: 0.1.15 -> 0.1.18
Date: Mon, 30 Nov 2026 13:11:38 +0000
Message-ID: <595558.patch.d9b49d254714@nixpkgs.nixlore.dev>
In-Reply-To: <595558@nixpkgs.nixlore.dev>
References: <595558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595558/commits/d9b49d25471485d5d4db4bc5ec4192880539131e
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/herdrdev/herdr-app/blob/v0.1.18/CHANGELOG.md

Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/he/herdr-desktop/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index 904d15f51225..c482875c8986 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -40,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.15";
+  version = "0.1.18";
 
   __structuredAttrs = true;
 
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-CNktD+tQrMMN4vpzFPZkZWnwDalaTkUV0A2UiLVeO3E=";
+    hash = "sha256-DZ1Fa0dvv+oFabF5aeTlg2BErtnhqPi65jU01IkeIic=";
   };
 
-  cargoHash = "sha256-usCdairGam65XVKtb1jJpRC0tNXnoafAnMFQjPgvgqQ=";
+  cargoHash = "sha256-VvCvQEnkS1ocY6+kRukd4DTiYA99aSA6c4KZmphz24g=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -128,10 +128,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '"A build from source: it updates with git, not here."' \
           '"Managed by nix: update it there."'
 
-      # The tests use /var/tmp, which the sandbox lacks.
-      for f in src/{mod_files.rs,mods.rs,mods/lifecycle_tests.rs,mods/render_tests.rs,update_notes.rs,window.rs}; do
-        substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
-      done
+      # These tests ignore HERDR_TEST_TMPDIR and use /var/tmp, which the sandbox
+      # lacks; drop this once https://github.com/herdrdev/herdr-app/pull/1360 is released.
+      substituteInPlace src/programs.rs src/window.rs \
+        --replace-fail 'std::path::PathBuf::from("/var/tmp")' 'crate::test_tmp()'
 
       # The remote shell tests start /bin/bash, which the sandbox lacks.
       substituteInPlace src/remote_shell.rs \
@@ -175,6 +175,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The render and pixel tests draw real frames, on Mesa's software Vulkan
   # driver; the test binaries don't get the RUNPATH entries from postFixup.
   preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # The tests put their scratch data in /var/tmp, which the sandbox lacks.
+    export HERDR_TEST_TMPDIR=$TMPDIR
     export VK_DRIVER_FILES=${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json
     export LD_LIBRARY_PATH=${lib.makeLibraryPath dlopenLibs}
     # The pixel tests also lay out text, and the sandbox has no fonts.
