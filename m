From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cc-switch-cli: 5.10.5 -> 5.11.3
Date: Fri, 13 Nov 2026 14:39:16 +0000
Message-ID: <587711.patch.8d0e1b6e5e33@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/8d0e1b6e5e3394e7df742dc218302aaad5006169
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the skip-non-utf8-filename-test patch, which is part of this release.

Changelog: https://github.com/SaladDay/cc-switch-cli/releases/tag/v5.11.3

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index bce76a9ed7c1..753974b257c0 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch2,
   versionCheckHook,
   stdenv,
   installShellFiles,
@@ -12,29 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cc-switch-cli";
-  version = "5.10.5";
+  version = "5.11.3";
 
   src = fetchFromGitHub {
     owner = "SaladDay";
     repo = "cc-switch-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RreuW2hlJFH2ETQPwUOB/DE3CtyK8+sEqjbb5cWbR0g=";
+    hash = "sha256-xws/t6NKnIwK651uC/IzhGLW90/VZBJtaDX8QzVBFEs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
 
-  cargoHash = "sha256-OiK0PN1ILtMzl9+QndPnYa1PdFM2Y3BmE7MYJjAWnDc=";
-
-  patches = [
-    (fetchpatch2 {
-      # already merged but not yet released
-      # https://github.com/SaladDay/cc-switch-cli/pull/463
-      name = "cc-switch-cli-skip-non-utf8-filename-test-on-macos";
-      url = "https://github.com/SaladDay/cc-switch-cli/commit/1ae36f7ac66e3a837c064c8c3fb1c56449f3f7c1.patch?full_index=1";
-      relative = "src-tauri";
-      hash = "sha256-qMwAnjBsZZk8xwdlrVx/GpRW7DT+JNbONKxdK583xU4=";
-    })
-  ];
+  cargoHash = "sha256-VEpDWh8fHG+889IMVFmq2d+6TGStbqdJolD2cpfkjxc=";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
