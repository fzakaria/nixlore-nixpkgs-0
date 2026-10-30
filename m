From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.80.0 -> 0.81.0
Date: Fri, 30 Oct 2026 19:11:18 +0000
Message-ID: <581087.patch.b653f420eccd@nixpkgs.nixlore.dev>
In-Reply-To: <581087@nixpkgs.nixlore.dev>
References: <581087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581087/commits/b653f420eccd94e56a21410c97f1368f0cea5e0a
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests run python3 as a child process, which the check phase did not
have: shell_exec's test_cmd_delayed_stream_retains_output_after_invalid_utf8
and signal_forwarder's operation_cancellation_survives_scope_retirement_and_resets.
Add python3 to nativeCheckInputs.

Changelog: https://github.com/max-sixty/worktrunk/blob/v0.81.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wo/worktrunk/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 53088f243d86..5760a70821e7 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   gitMinimal,
+  python3,
   installShellFiles,
   installAgentSkills,
   versionCheckHook,
@@ -13,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.80.0";
+  version = "0.81.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wT9V9A6ty4yCp/wJ9F92AC5SrsQzemEb8/d2NSjH/SY=";
+    hash = "sha256-Sgim8WgH5nGr1GhSZRtwkRu87b/S2W9gp7eHgtTGBAo=";
   };
 
-  cargoHash = "sha256-CVk7tSdt0eh7MtbbMruU1f4664tlnQPjQ2ovXfRcbIA=";
+  cargoHash = "sha256-cJ5rd4+5IIxuUTWWAe5DF2cDU+lyZVMUq+l+I029peU=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
@@ -30,6 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # fall back gracefully when no git history is available (Nix sandbox).
   env.VERGEN_IDEMPOTENT = "1";
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/shell_exec.rs \
+      --replace-fail '/usr/bin/python3' 'python3'
+  '';
+
   nativeBuildInputs = [
     installShellFiles
     installAgentSkills
@@ -51,7 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/wt config shell completions zsh)
   '';
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    # shell_exec and signal_forwarder tests run python3 as a child process
+    python3
+  ];
 
   checkFlags = [
     # Integration tests use insta snapshots with environment-specific paths
