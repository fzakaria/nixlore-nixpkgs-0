From: "Brancen Gregory" <brancengregory@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] arf: 0.5.3 -> 0.6.0
Date: Wed, 08 Apr 2026 08:01:42 +0000
Message-ID: <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
In-Reply-To: <507808@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808/commits/18a3a82fa24f9035d4eb09a967c4df8643c8978b
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arf/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index 00955c8d8c94..f0ccae9d1333 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   R,
@@ -13,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.5.3";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -21,13 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ema0s5whJwYY9Bg3HSKf1XFWqANzuoJgpqSVsVKBoWg=";
+    hash = "sha256-eMmuk4g7+vVFa2VuvbsEuRAGpPzh/hv016hz3rHBnmc=";
   };
 
-  cargoHash = "sha256-yGV/JSqK03bSoHsvbDyg4d+1Zf59nsT8tg9YH4oL7Lg=";
+  cargoHash = "sha256-aVb3SwPKpgQXPRQJpSQxlor0AFVoPtXfH7bndkwHnfk=";
 
-  # The test suite spawns helper scripts with a `#!/bin/sh` shebang, which does
-  # not exist inside the build sandbox.
+  # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
+  # which does not exist inside the build sandbox.
   postPatch = ''
     substituteInPlace \
       crates/arf-console/tests/tui/support.rs \
@@ -63,6 +64,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     "--skip=history::history_menu_selection_replaces_existing_buffer"
     "--skip=external::formatter::tests::formatter_process_receives_stdin_and_expected_arguments"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # These TUI tests time out on Darwin with sandboxing enabled.
+    # The restart test also times out with sandboxing disabled.
+    "--skip=history::replacing_error_option_leaves_history_status_unavailable"
+    "--skip=restart::restart_preserves_environment_and_reconnects_ipc"
   ];
 
   doInstallCheck = true;
