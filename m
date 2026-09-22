From: "Alyssa Evans" <alyda@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weave: 0.3.6 -> 0.5.4
Date: Tue, 22 Sep 2026 00:46:40 +0000
Message-ID: <565684.patch.17fa80230316@nixpkgs.nixlore.dev>
In-Reply-To: <565684@nixpkgs.nixlore.dev>
References: <565684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565684/commits/17fa80230316bdabb32f9fd56be58362672d8634
X-GitHub-Login: alycda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ataraxy-labs/weave/releases/tag/v0.5.4

0.4 added crates/weave-driver/tests/public_properties.rs, which builds a
conflicted merge with git and then aborts it. The sandbox has no git on
PATH, so the test panics before it asserts anything:

    thread 'aborting_a_conflicted_merge_restores_the_pre_merge_state'
    panicked at crates/weave-driver/tests/public_properties.rs:20:10:
    failed to run git: Os { code: 2, kind: NotFound,
    message: "No such file or directory" }

Hence nativeCheckInputs. It is part of this commit rather than a separate
one because at 0.3.6 there is no test that needs git, so the addition
would be dead config on its own.

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5)
---
 pkgs/by-name/we/weave/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weave/package.nix b/pkgs/by-name/we/weave/package.nix
index 1f38eab1cfc0..916fd46e8e2b 100644
--- a/pkgs/by-name/we/weave/package.nix
+++ b/pkgs/by-name/we/weave/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  git,
   rustPlatform,
   nix-update-script,
   versionCheckHook,
@@ -10,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weave";
-  version = "0.3.6";
+  version = "0.5.4";
 
   __structuredAttrs = true;
 
@@ -18,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ataraxy-labs";
     repo = "weave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VlJUXAXlWpFGlJgAEhhdeX35AZV/G/IJlXEjU/7SfJg=";
+    hash = "sha256-en8HwzvC2uPBwyHnQyUHrRLvWyWDWPptfTpX353i/pU=";
   };
 
-  cargoHash = "sha256-ZPe9l3S88idwYrayT5mmagW/VdA0VlUHTDXVyHoOF1w=";
+  cargoHash = "sha256-LYcHCc3OkBmWY9tSpm3Mp+Dw/CRoTICngL7+GkUDAHk=";
 
   cargoBuildFlags = [
     "--bin"
@@ -48,6 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
+  # crates/weave-driver/tests/public_properties.rs, added after 0.3.6,
+  # shells out to git to build a conflicted merge and then abort it.
+  nativeCheckInputs = [ git ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
