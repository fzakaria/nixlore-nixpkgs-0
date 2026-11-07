From: "rohan879" <rohanshah120603@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] herdr-desktop: 0.1.10 -> 0.1.13
Date: Sat, 07 Nov 2026 19:13:53 +0000
Message-ID: <584646.patch.a2008e937ced@nixpkgs.nixlore.dev>
In-Reply-To: <584646@nixpkgs.nixlore.dev>
References: <584646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584646/commits/a2008e937ced490810d4b4fe6250c73139671983
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/herdrdev/herdr-app/blob/v0.1.13/CHANGELOG.md

The tests in this release call /bin/test and /bin/bash, write to
/var/tmp in window.rs, run curl and git, and render text, so they get
store paths, $TMPDIR, check inputs and DejaVu through makeFontsConf.
Four tests are skipped: three read element bounds that only debug
builds record, and one needs /usr/bin and a /bin/sh that is not BusyBox.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/herdr-desktop/package.nix | 44 +++++++++++++++++++----
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index c79d90c7ac92..8612408b48d1 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -18,6 +18,12 @@
   wayland,
   vulkan-loader,
   mesa,
+  makeFontsConf,
+  dejavu_fonts,
+  bash,
+  coreutils,
+  curl,
+  git,
   writableTmpDirAsHomeHook,
   xdg-utils,
   herdr-core,
@@ -35,7 +41,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.10";
+  version = "0.1.13";
 
   __structuredAttrs = true;
 
@@ -44,10 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ElraUWks2i8aJJhkbwpz43k6ttOV55NMPek344wgyZs=";
+    hash = "sha256-vM25epPf+4Y+gUj/2BTQ6fpOIBI7T5UddFdlMAr6X0o=";
   };
 
-  cargoHash = "sha256-euxSTVGKqaFfJh9umqPeaDYej5ytFXgLECeL62V1SrY=";
+  cargoHash = "sha256-7bz9iEMvf2o2I0SsnXaZ0135PlMm73DrJ9ZhSqAjcKY=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -99,6 +105,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '"xdg-open"' '"${lib.getExe' xdg-utils "xdg-open"}"'
       substituteInPlace vendor/gpui-pre-linux/src/linux/platform.rs \
         --replace-fail 'new_std_command("xdg-open")' 'new_std_command("${lib.getExe' xdg-utils "xdg-open"}")'
+
+      # Outside macOS this check only exists for a test, which calls
+      # /bin/test; the sandbox lacks it.
+      substituteInPlace src/core_bin.rs \
+        --replace-fail 'Command::new("/bin/test")' 'Command::new("${lib.getExe' coreutils "test"}")'
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Ghostty's build calls these by absolute path, which the sandbox lacks.
@@ -124,9 +135,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
           '"Managed by nix: update it there."'
 
       # The tests use /var/tmp, which the sandbox lacks.
-      for f in src/{mod_files.rs,mods.rs,mods/lifecycle_tests.rs,mods/render_tests.rs,update_notes.rs}; do
+      for f in src/{mod_files.rs,mods.rs,mods/lifecycle_tests.rs,mods/render_tests.rs,update_notes.rs,window.rs}; do
         substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
       done
+
+      # The remote shell tests start /bin/bash, which the sandbox lacks.
+      substituteInPlace src/remote_shell.rs \
+        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
     '';
 
   preBuild = ''
@@ -138,12 +153,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The render tests need Metal, which the sandbox does not provide.
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  # Some tests run programs in $HOME.
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    # An updater test fetches from a local server with curl.
+    curl
+    # The folder watcher tests set up repositories with git.
+    git
+    # Some tests run programs in $HOME.
+    writableTmpDirAsHomeHook
+  ];
 
   checkFlags = [
-    # Reads element bounds that only debug builds record.
+    # Read element bounds that only debug builds record.
     "--skip=window::tests::fitted_popups_use_their_rendered_size_at_the_window_edge"
+    "--skip=terminal::tests::each_terminal_keeps_its_find_bar_inside_its_own_pane"
+    "--skip=terminal::tests::find_bar_chevrons_step_older_up_and_newer_down"
+    "--skip=terminal::tests::shipped_find_binding_opens_search_but_ctrl_f_reaches_the_program"
+    # Clears PATH to /usr/bin:/bin and runs /usr/bin/printf under an
+    # interactive /bin/sh; the sandbox has no /usr/bin, and its /bin/sh is
+    # BusyBox, which greets with a banner.
+    "--skip=remote_shell::tests::missing_shell_keeps_working_with_sh"
     # Races a thread against GPUI's test scheduler and fails now and then.
     "--skip=mods::lifecycle_tests::close_starts_native_work_before_releasing_the_copy"
     # Upstream's check that THIRD-PARTY-NOTICES matches the vendored sources;
@@ -156,6 +184,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
     export VK_DRIVER_FILES=${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json
     export LD_LIBRARY_PATH=${lib.makeLibraryPath dlopenLibs}
+    # The pixel tests also lay out text, and the sandbox has no fonts.
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}
   '';
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
