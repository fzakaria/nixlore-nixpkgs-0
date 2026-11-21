From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ortie: 2.1.0 -> 3.0.0
Date: Sat, 21 Nov 2026 11:29:06 +0000
Message-ID: <591248.patch.c36bb8efa475@nixpkgs.nixlore.dev>
In-Reply-To: <591248@nixpkgs.nixlore.dev>
References: <591248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591248/commits/c36bb8efa475cafbc0ba130d4cdcf72e2035b1a9
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  4 ++
 pkgs/by-name/or/ortie/package.nix    | 57 ++++++++--------------------
 2 files changed, 20 insertions(+), 41 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b410880e104b..707996686153 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -14,6 +14,10 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
+- `ortie` 3.0.0 brings breaking changes.
+  It drops the configuration wizard and the hooks, and prints `--json` keys in camelCase.
+  See the [release notes](https://github.com/pimalaya/ortie/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/ortie/blob/v3.0.0/MIGRATION.md).
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
index e79cfaded075..2acfdb700549 100644
--- a/pkgs/by-name/or/ortie/package.nix
+++ b/pkgs/by-name/or/ortie/package.nix
@@ -3,13 +3,11 @@
   buildFeatures ? [ ],
   buildNoDefaultFeatures ? false,
   buildPackages,
-  dbus,
   fetchFromGitHub,
   installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
-  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
@@ -18,20 +16,7 @@
 
 let
   nativeTls = builtins.elem "native-tls" buildFeatures;
-  notify = builtins.elem "notify" buildFeatures;
-
-  # dbus calls libgcc outline atomics that the static aarch64 link cannot
-  # resolve (__aarch64_ldset4_sync & co), so inline them instead.
-  dbus' =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 then
-      dbus.overrideAttrs (old: {
-        env = (old.env or { }) // {
-          NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -mno-outline-atomics";
-        };
-      })
-    else
-      dbus;
-
+  rustlsAws = builtins.elem "rustls-aws" buildFeatures;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
@@ -39,23 +24,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit buildNoDefaultFeatures;
 
   pname = "ortie";
-  version = "2.1.0";
-  cargoHash = "sha256-ZAW+Coyv1DVmF2HWr7CmFMtQT9hNaS+1koWoZCJ+Wsc=";
+  version = "3.0.0";
+  cargoHash = "sha256-AOKGfH+oCe62cjZhfwr0F2AXRZFq9xrX9OqsZUOB2Cc=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "ortie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5KRXPIDYBfF/2fNnrJur8WdfLYvgtJWlTWA7YD8yYWg=";
+    hash = "sha256-AX13jg8wVlDNABDe8IcdCEOEdoNm6Twr2HZ/CHaqOdI=";
   };
 
   env = {
-    # pkg-config hands the linker libdbus but no rpath, leaving a binary that
-    # cannot find it: not in postInstall, which runs it, nor once installed.
-    NIX_LDFLAGS = lib.optionalString (notify && !stdenv.hostPlatform.isWindows) (
-      "-rpath " + lib.getLib dbus' + "/lib"
-    );
-
     # openssl should not be provided by vendors, not even on windows
     OPENSSL_NO_VENDOR = 1;
   };
@@ -65,18 +44,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = [
-    aws-lc
-    libgit2
-  ]
-  ++ lib.optional nativeTls openssl
-  # dbus is provided by vendors on windows
-  ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+  buildInputs = lib.optional nativeTls openssl ++ lib.optional rustlsAws aws-lc;
 
-  buildFeatures =
-    buildFeatures
-    # dbus is provided by vendors on windows
-    ++ lib.optional (notify && stdenv.hostPlatform.isWindows) "vendored";
+  inherit buildFeatures;
 
   postInstall =
     let
@@ -87,9 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
           lib.getExe buildPackages.ortie;
     in
     ''
-      mkdir -p $out/share/{completions,man}
-      ${exe} manuals "$out"/share/man
-      ${exe} completions -d "$out"/share/completions bash elvish fish powershell zsh
+      mkdir -p $out/share/{completions,man,schemas}
+      install -Dm644 config.sample.toml "$out"/share/doc/ortie/config.sample.toml
+      ${exe} manual -d "$out"/share/man
+      ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
+      ${exe} json-schema -d "$out"/share/schemas
     ''
     + lib.optionalString installManPages ''
       installManPage "$out"/share/man/*
@@ -101,11 +73,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh "$out"/share/completions/_ortie
     '';
 
-  # disable impure integration tests
+  # disable impure integration tests: they bind sockets and spawn processes
   cargoTestFlags = [ "--bins" ];
 
+  # two unit tests of 3.0.0 bind a loopback socket
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    description = "CLI to manage OAuth 2.0 tokens";
+    description = "CLI to manage OAuth tokens";
     mainProgram = "ortie";
     homepage = "https://github.com/pimalaya/ortie";
     changelog = "https://github.com/pimalaya/ortie/releases/tag/${finalAttrs.src.tag}";
