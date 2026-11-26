From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himalaya: 2.2.1 -> 3.0.0
Date: Thu, 26 Nov 2026 21:21:14 +0000
Message-ID: <593854.patch.66f342804da2@nixpkgs.nixlore.dev>
In-Reply-To: <593854@nixpkgs.nixlore.dev>
References: <593854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593854/commits/66f342804da228ce14becac03642193b44e0cba8
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  5 +++
 pkgs/by-name/hi/himalaya/package.nix | 47 +++++++++++++++++++++-------
 2 files changed, 41 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 62897c0404d7..8187031b20fb 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,6 +9,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `himalaya` 3.0.0 brings breaking changes.
+  It becomes a low-level CLI: it drops the configuration wizard, the m2dir backend, the `HIMALAYA_CONFIG` variable and the table, colour and glyph options, refuses unknown configuration keys, and changes the text and `--json` outputs and the exit codes.
+  The sample configuration is installed as `share/doc/himalaya/config.sample.toml`.
+  See the [release notes](https://github.com/pimalaya/himalaya/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/himalaya/blob/v3.0.0/MIGRATION.md).
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
index 160b14db88c2..f1ce4500d2ad 100644
--- a/pkgs/by-name/hi/himalaya/package.nix
+++ b/pkgs/by-name/hi/himalaya/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   buildFeatures ? [ ],
   buildNoDefaultFeatures ? false,
   buildPackages,
@@ -7,16 +8,28 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
-  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
   sqlite,
   stdenv,
+  windows,
 }:
 
 let
   nativeTls = builtins.elem "native-tls" buildFeatures;
+  rustlsAws = builtins.elem "rustls-aws" buildFeatures;
+  pimdir = !buildNoDefaultFeatures || builtins.elem "pimdir" buildFeatures;
+
+  # nixpkgs' mingw sqlite fails its pthread probe and compiles
+  # single-threaded, defining no sqlite3_mutex_* rusqlite links against
+  sqlite' =
+    if stdenv.hostPlatform.isWindows then
+      sqlite.overrideAttrs (old: {
+        buildInputs = (old.buildInputs or [ ]) ++ [ windows.pthreads ];
+      })
+    else
+      sqlite;
 
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,31 +38,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit buildFeatures buildNoDefaultFeatures;
 
   pname = "himalaya";
-  version = "2.2.1";
-  cargoHash = "sha256-KDsvF8wHMIEw+rjBJpUTgX6QIhcCMVjLWcPWklpxG3Q=";
+  version = "3.0.0";
+  cargoHash = "sha256-uMdU0l5A/BYPNyJt1Oh2MH+0xTxwwpZ9W6u/mH8a+Zk=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "himalaya";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fYspChAGb0PLdsgP5GViAwp4NdmDXDyait0mpqIkGfQ=";
+    hash = "sha256-cFWCnXgFFQ8ciyhGhJXRKaOvCRBDtuUMBjZSsgLAQio=";
   };
 
   # openssl should not be provided by vendors, not even on windows
   env.OPENSSL_NO_VENDOR = 1;
 
+  # pkg-config hands the linker libsqlite3 but no rpath, leaving a binary that
+  # cannot find it: not in postInstall, which runs it, nor once installed.
+  env.NIX_LDFLAGS = "-rpath " + lib.getLib sqlite' + "/lib";
+
   nativeBuildInputs = [
     pkg-config
     installShellFiles
   ];
 
-  buildInputs = [
-    libgit2
-    sqlite
-  ]
-  ++ lib.optionals nativeTls [
-    openssl
-  ];
+  buildInputs =
+    lib.optional pimdir sqlite' ++ lib.optional nativeTls openssl ++ lib.optional rustlsAws aws-lc;
+
+  # the tests' dev-dependencies link sqlite, whatever the features
+  checkInputs = [ sqlite' ];
 
   postInstall =
     let
@@ -61,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     ''
       mkdir -p $out/share/{completions,man,schemas}
+      install -Dm644 config.sample.toml "$out"/share/doc/himalaya/config.sample.toml
       ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
       ${exe} manual -d "$out"/share/man
       ${exe} json-schema -d "$out"/share/schemas
@@ -75,6 +91,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh "$out"/share/completions/_himalaya
     '';
 
+  # disable impure integration tests: they bind sockets and spawn processes
+  cargoTestFlags = [
+    "--bins"
+    "--lib"
+  ];
+
+  # some unit tests require network, should be fixed for next release
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "CLI to manage emails";
     mainProgram = "himalaya";
