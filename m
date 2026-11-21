From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro: 2.0.0 -> 3.0.0
Date: Sat, 21 Nov 2026 14:46:31 +0000
Message-ID: <591346.patch.b1b4e7e8b1a2@nixpkgs.nixlore.dev>
In-Reply-To: <591346@nixpkgs.nixlore.dev>
References: <591346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591346/commits/b1b4e7e8b1a2f69c9dce4bbf45f60263a900080a
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/co/comodoro/package.nix | 22 +++++++++++-----------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b410880e104b..f4d297a3d27f 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -14,6 +14,10 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
+- `comodoro` 3.0.0 brings breaking changes.
+  It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
+  See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 8487d0414d2d..325f43244103 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -8,7 +8,6 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
-  libgit2,
   pkg-config,
   rustPlatform,
   stdenv,
@@ -41,14 +40,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit buildNoDefaultFeatures;
 
   pname = "comodoro";
-  version = "2.0.0";
-  cargoHash = "sha256-GA1Snf7EEM5ue6HE1QquW0xXu/qwdhQITqBDjOP9+zk=";
+  version = "3.0.0";
+  cargoHash = "sha256-cECMJcYUm811pX8wXMBvh91TIvoGloslSKpZlLz8YOs=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "comodoro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W/ZTgQ7JsVOjkbK8JjoTf154v5RTnQZ5d6AAlL/RTNs=";
+    hash = "sha256-rDXEOqxFncnqm/Eq8gn6rP5Cyz93qNx0dCqsp7x8nJE=";
   };
 
   # pkg-config hands the linker libdbus but no rpath, leaving a binary that
@@ -63,7 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # dbus is provided by vendors on windows
-  buildInputs = [ libgit2 ] ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+  buildInputs = lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
 
   buildFeatures =
     buildFeatures'
@@ -80,9 +79,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     ''
       mkdir -p $out/share/{completions,man,schemas}
+      install -Dm644 config.sample.toml "$out"/share/doc/comodoro/config.sample.toml
       ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
-      ${exe} manual "$out"/share/man
-      ${exe} json-schema "$out"/share/schemas
+      ${exe} manual -d "$out"/share/man
+      ${exe} json-schema -d "$out"/share/schemas
     ''
     + lib.optionalString installManPages ''
       installManPage "$out"/share/man/*
@@ -95,10 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
 
   # disable impure integration tests: they bind sockets and spawn processes
-  cargoTestFlags = [
-    "--bins"
-    "--lib"
-  ];
+  cargoTestFlags = [ "--bins" ];
+
+  # the unit tests of 3.0.0 bind a loopback socket
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "CLI to manage timers";
