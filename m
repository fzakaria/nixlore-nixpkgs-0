From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: remove superfluous LIBGIT2_NO_VENDOR = 1/true
Date: Sat, 07 Nov 2026 12:29:46 +0000
Message-ID: <584460.patch.a9ece250a5b7@nixpkgs.nixlore.dev>
In-Reply-To: <584460@nixpkgs.nixlore.dev>
References: <584460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584460/commits/a9ece250a5b74b6fdba6b8b4307d5af4d32d9cad
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108 this variable is automatically set in cargoSetupHook.
---
 pkgs/by-name/bi/biome/package.nix                 | 1 -
 pkgs/by-name/bl/bleur/package.nix                 | 2 --
 pkgs/by-name/ca/cargo-clone/package.nix           | 2 --
 pkgs/by-name/ca/cargo-codspeed/package.nix        | 4 ----
 pkgs/by-name/ca/cargo-crev/package.nix            | 2 --
 pkgs/by-name/ca/cargo-dephell/package.nix         | 4 ----
 pkgs/by-name/ca/cargo-generate/package.nix        | 4 ----
 pkgs/by-name/ca/cargo-outdated/package.nix        | 2 --
 pkgs/by-name/ca/cargo-preflight/package.nix       | 5 -----
 pkgs/by-name/ca/cargo-udeps/package.nix           | 2 --
 pkgs/by-name/ca/cargo-ui/package.nix              | 4 ----
 pkgs/by-name/ca/cargo-unused-features/package.nix | 4 ----
 pkgs/by-name/ca/cargo-update/package.nix          | 4 ----
 pkgs/by-name/de/delta/package.nix                 | 5 -----
 pkgs/by-name/di/dioxus-cli/package.nix            | 5 -----
 pkgs/by-name/ez/eza/package.nix                   | 2 --
 pkgs/by-name/ff/fff-mcp/package.nix               | 2 --
 pkgs/by-name/fl/fluere/package.nix                | 5 -----
 pkgs/by-name/ge/gex/package.nix                   | 4 ----
 pkgs/by-name/gi/git-absorb/package.nix            | 5 -----
 pkgs/by-name/gi/git-branchless/package.nix        | 5 -----
 pkgs/by-name/gi/git-cliff/package.nix             | 6 ------
 pkgs/by-name/gi/git-dive/package.nix              | 5 -----
 pkgs/by-name/gi/git-graph/package.nix             | 2 --
 pkgs/by-name/gi/git-mit/package.nix               | 4 ----
 pkgs/by-name/gi/git-warp-time/package.nix         | 4 ----
 pkgs/by-name/gi/git-xet/package.nix               | 2 --
 pkgs/by-name/gi/gitbutler/package.nix             | 3 ---
 pkgs/by-name/gi/gitlogue/package.nix              | 6 ------
 pkgs/by-name/gi/gittype/package.nix               | 3 ---
 pkgs/by-name/gr/gradient-cli/package.nix          | 5 -----
 pkgs/by-name/gr/gradient/package.nix              | 6 ------
 pkgs/by-name/hk/hk/package.nix                    | 1 -
 pkgs/by-name/ju/jujutsu/package.nix               | 7 -------
 pkgs/by-name/kn/knope/package.nix                 | 2 --
 pkgs/by-name/me/mediaharbor/package.nix           | 1 -
 pkgs/by-name/no/norgolith/package.nix             | 5 -----
 pkgs/by-name/pe/pesde/package.nix                 | 2 --
 pkgs/by-name/pi/pixi/package.nix                  | 5 -----
 pkgs/by-name/pl/pls/package.nix                   | 2 --
 pkgs/by-name/pr/projectable/package.nix           | 5 -----
 pkgs/by-name/ra/rainfrog/package.nix              | 2 --
 pkgs/by-name/sm/smeagol/package.nix               | 6 ------
 pkgs/by-name/sp/spr/package.nix                   | 2 --
 pkgs/by-name/st/starship-jj/package.nix           | 2 --
 pkgs/by-name/st/stax/package.nix                  | 2 --
 pkgs/by-name/te/teamtype/package.nix              | 4 ----
 pkgs/by-name/ut/utpm/package.nix                  | 4 ----
 pkgs/by-name/wa/wallust/package.nix               | 2 --
 pkgs/by-name/ze/zed-editor/package.nix            | 4 ----
 pkgs/by-name/ze/zee/package.nix                   | 2 --
 51 files changed, 179 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index 4bb477b1baa8..6aaea6cd3b22 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -58,7 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     BIOME_VERSION = finalAttrs.version;
-    LIBGIT2_NO_VENDOR = 1;
     INSTA_UPDATE = "no";
   };
 
diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
index 6c29d93eb715..19db377baf60 100644
--- a/pkgs/by-name/bl/bleur/package.nix
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -21,8 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-edeegm0QeXqj0E46+BHcmJMU1Ewn6p9hi3WArDtyVnI=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
diff --git a/pkgs/by-name/ca/cargo-clone/package.nix b/pkgs/by-name/ca/cargo-clone/package.nix
index 70fb2fd8be25..0b95ed94724f 100644
--- a/pkgs/by-name/ca/cargo-clone/package.nix
+++ b/pkgs/by-name/ca/cargo-clone/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AFCCXZKm6XmiaayOqvGhMzjyMwAqVK1GZccWHWV5/9c=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
index 2ed1be99f5af..3a1f4112d211 100644
--- a/pkgs/by-name/ca/cargo-codspeed/package.nix
+++ b/pkgs/by-name/ca/cargo-codspeed/package.nix
@@ -48,10 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_criterion_build_and_run_filtered_by_name_single"
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     changelog = "https://github.com/CodSpeedHQ/codspeed-rust/releases/tag/v${finalAttrs.version}";
     description = "Cargo extension to build & run your codspeed benchmarks";
diff --git a/pkgs/by-name/ca/cargo-crev/package.nix b/pkgs/by-name/ca/cargo-crev/package.nix
index 7bcbf0ba6eb0..1875c5b64417 100644
--- a/pkgs/by-name/ca/cargo-crev/package.nix
+++ b/pkgs/by-name/ca/cargo-crev/package.nix
@@ -26,8 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-CYvvwgDZ+yAr7kLGEVZLVx7+sZUc5vu85AT5xLJBSbQ=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   preCheck = ''
     export HOME=$(mktemp -d)
     git config --global user.name "Nixpkgs Test"
diff --git a/pkgs/by-name/ca/cargo-dephell/package.nix b/pkgs/by-name/ca/cargo-dephell/package.nix
index 8545b6c6ca6a..db0b46897649 100644
--- a/pkgs/by-name/ca/cargo-dephell/package.nix
+++ b/pkgs/by-name/ca/cargo-dephell/package.nix
@@ -42,10 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     description = "Tool to analyze the third-party dependencies imported by a rust crate or rust workspace";
     mainProgram = "cargo-dephell";
diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 4663667c5e67..eed7705be31a 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -59,10 +59,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=utils::tests::should_canonicalize"
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     description = "Tool to generate a new Rust project by leveraging a pre-existing git repository as a template";
     mainProgram = "cargo-generate";
diff --git a/pkgs/by-name/ca/cargo-outdated/package.nix b/pkgs/by-name/ca/cargo-outdated/package.nix
index e567b6d26174..de664d645142 100644
--- a/pkgs/by-name/ca/cargo-outdated/package.nix
+++ b/pkgs/by-name/ca/cargo-outdated/package.nix
@@ -20,8 +20,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-51UjhAC2boNgW5kc7WxZOxcnXirw1E07CjLRcj/GEOM=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
index 4b4d8b000071..c9da52540f99 100644
--- a/pkgs/by-name/ca/cargo-preflight/package.nix
+++ b/pkgs/by-name/ca/cargo-preflight/package.nix
@@ -24,11 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-q/JbaFr1ISe0OiKeGBQQlZ2TaMTJkLABilibcp98svM=";
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBZ_SYS_STATIC = 0;
-  };
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ca/cargo-udeps/package.nix b/pkgs/by-name/ca/cargo-udeps/package.nix
index b49ce1dc93bb..466d4dee9487 100644
--- a/pkgs/by-name/ca/cargo-udeps/package.nix
+++ b/pkgs/by-name/ca/cargo-udeps/package.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-DGfAsBucFRFJkjmJkpTpNfQO79jaNa5NezXKf7hYYeM=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   # TODO figure out how to use provided curl instead of compiling curl from curl-sys
diff --git a/pkgs/by-name/ca/cargo-ui/package.nix b/pkgs/by-name/ca/cargo-ui/package.nix
index 0189818ba82d..e19d5cd2887d 100644
--- a/pkgs/by-name/ca/cargo-ui/package.nix
+++ b/pkgs/by-name/ca/cargo-ui/package.nix
@@ -56,10 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     # last successful hydra build on darwin was in 2024
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/ca/cargo-unused-features/package.nix b/pkgs/by-name/ca/cargo-unused-features/package.nix
index 5f1e77b5d509..4f4d2175947d 100644
--- a/pkgs/by-name/ca/cargo-unused-features/package.nix
+++ b/pkgs/by-name/ca/cargo-unused-features/package.nix
@@ -30,10 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     description = "Tool to find potential unused enabled feature flags and prune them";
     homepage = "https://github.com/timonpost/cargo-unused-features";
diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 26edaa0a2928..c803d3301a33 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -56,10 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage man/*.1
   '';
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     description = "Cargo subcommand for checking and applying updates to installed executables";
     homepage = "https://github.com/nabijaczleweli/cargo-update";
diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index cc50abf76fd2..50107bddb82d 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -42,11 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ git ];
 
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 05d606f21f46..10315e014c99 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -33,11 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optional (!withTelemetry) "disable-telemetry";
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   nativeBuildInputs = [
     pkg-config
     cacert
diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index a5c9612795ba..e622eede5729 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -30,8 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-IRG+mVgU8ZZ8PsxZWqmf3ZjW8fGL0RD0CwIrjsL366I=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/ff/fff-mcp/package.nix b/pkgs/by-name/ff/fff-mcp/package.nix
index 816f8c8e4e56..b7757316bae9 100644
--- a/pkgs/by-name/ff/fff-mcp/package.nix
+++ b/pkgs/by-name/ff/fff-mcp/package.nix
@@ -25,8 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ libgit2 ];
 
-  env.LIBGIT2_NO_VENDOR = "1";
-
   # The workspace also holds a Neovim FFI crate, a C library and Python/Node
   # bindings; none of them are wanted here.
   cargoBuildFlags = [
diff --git a/pkgs/by-name/fl/fluere/package.nix b/pkgs/by-name/fl/fluere/package.nix
index 3798ca47a063..f0435d803b51 100644
--- a/pkgs/by-name/fl/fluere/package.nix
+++ b/pkgs/by-name/fl/fluere/package.nix
@@ -40,11 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  env = {
-    LIBGIT2_NO_VENDOR = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index d414aacfa123..07c9b6cbcb69 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -29,10 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   cargoHash = "sha256-GiZfSshLDsKW7ZhMuADCW+CV862asrzxpgUXtWX/pV4=";
 
   meta = {
diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index 43afc6408275..b61532a43bd2 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -34,11 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8uCXk5bXn/x4QXbGOROGlWYMSqIv+/7dBGZKbYkLfF4=";
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBZ_SYS_STATIC = 0;
-  };
-
   nativeCheckInputs = [
     gitMinimal
   ];
diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 9176f5389bb9..c1b2f34a3db3 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -28,11 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-5uygCOzPNqHjKJfq2LFTfaRT/N++/AY/PwlBJ8j8QwM=";
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBZ_SYS_STATIC = 0;
-  };
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/gi/git-cliff/package.nix b/pkgs/by-name/gi/git-cliff/package.nix
index 826784a7a7fe..7db48b5914ec 100644
--- a/pkgs/by-name/gi/git-cliff/package.nix
+++ b/pkgs/by-name/gi/git-cliff/package.nix
@@ -25,12 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-yO8Ov2+cJky3JqePy2mnOd4AFEKJRuAirm/iozTwArU=";
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBZ_SYS_STATIC = 0;
-    ZSTD_SYS_USE_PKG_CONFIG = 1;
-  };
-
   # attempts to run the program on .git in src which is not deterministic
   doCheck = false;
 
diff --git a/pkgs/by-name/gi/git-dive/package.nix b/pkgs/by-name/gi/git-dive/package.nix
index 8a54f8f1ddd6..e333dc298d59 100644
--- a/pkgs/by-name/gi/git-dive/package.nix
+++ b/pkgs/by-name/gi/git-dive/package.nix
@@ -50,11 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     git config --global user.email nixbld@example.com
   '';
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    RUSTONIG_SYSTEM_LIBONIG = true;
-  };
-
   meta = {
     description = "Dive into a file's history to find root cause";
     homepage = "https://github.com/gitext-rs/git-dive";
diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 424e5874cc60..c1e2413ee817 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-+MAQ3TyfLrpbrgPIDT5KWrbwsfL49QnvIiVA0nsRMNU=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libgit2 ];
diff --git a/pkgs/by-name/gi/git-mit/package.nix b/pkgs/by-name/gi/git-mit/package.nix
index ecce0024e7b1..25368d20b46a 100644
--- a/pkgs/by-name/gi/git-mit/package.nix
+++ b/pkgs/by-name/gi/git-mit/package.nix
@@ -32,10 +32,6 @@ rustPlatform.buildRustPackage {
     zlib
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   meta = {
     description = "Minimalist set of hooks to aid pairing and link commits to issues";
     homepage = "https://github.com/PurpleBooth/git-mit";
diff --git a/pkgs/by-name/gi/git-warp-time/package.nix b/pkgs/by-name/gi/git-warp-time/package.nix
index c9580eb3a38a..046a633f587f 100644
--- a/pkgs/by-name/gi/git-warp-time/package.nix
+++ b/pkgs/by-name/gi/git-warp-time/package.nix
@@ -44,10 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     libgit2
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = "1";
-  };
-
   outputs = [
     "out"
     "doc"
diff --git a/pkgs/by-name/gi/git-xet/package.nix b/pkgs/by-name/gi/git-xet/package.nix
index 31c6286f3193..1ba1afb4744d 100644
--- a/pkgs/by-name/gi/git-xet/package.nix
+++ b/pkgs/by-name/gi/git-xet/package.nix
@@ -26,8 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-2f2lLSYcvllIKvyMlT5hphhkb0QY70wdTvncC1Lf4NI=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index f60e2e0f0c29..2fa3e343f186 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -180,9 +180,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     TUBRO_BINARY_PATH = lib.getExe turbo;
     TURBO_TELEMETRY_DISABLED = 1;
-
-    OPENSSL_NO_VENDOR = true;
-    LIBGIT2_NO_VENDOR = 1;
   };
 
   preBuild = ''
diff --git a/pkgs/by-name/gi/gitlogue/package.nix b/pkgs/by-name/gi/gitlogue/package.nix
index 8fec40612371..2e706bd7461e 100644
--- a/pkgs/by-name/gi/gitlogue/package.nix
+++ b/pkgs/by-name/gi/gitlogue/package.nix
@@ -44,12 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "diff_subcommand_with_staged_changes_quits_cleanly_in_pseudo_tty"
   ] (test: "--skip=${test}");
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-    LIBGIT2_NO_VENDOR = 1;
-    LIBSSH2_SYS_USE_PKG_CONFIG = 1;
-  };
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
diff --git a/pkgs/by-name/gi/gittype/package.nix b/pkgs/by-name/gi/gittype/package.nix
index 432d7411e62e..30de2c120897 100644
--- a/pkgs/by-name/gi/gittype/package.nix
+++ b/pkgs/by-name/gi/gittype/package.nix
@@ -35,9 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    OPENSSL_NO_VENDOR = 1;
-    LIBGIT2_NO_VENDOR = 1;
-    LIBSSH2_SYS_USE_PKG_CONFIG = 1;
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
 
diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index 06cf1bdd4008..22d29aa782e0 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -38,11 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optional withEval gradient.nix;
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   __darwinAllowLocalNetworking = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 22e7a3c3ccbb..6dd3df80a6af 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -56,12 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
   useNextest = true;
   checkFeatures = [ "gradient-daemon/mock" ];
   nativeCheckInputs = [
diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index bc3d2d139169..346e9148b9f7 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -53,7 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     HK_REQUIRE_EMBEDDED_PKL = "1";
-    LIBGIT2_NO_VENDOR = 1;
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 3bdb5424dbfc..3a752f0e9b03 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -70,13 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "!test(test_build_truncated_evolution_graph)"
   ];
 
-  env = {
-    # Disable vendored libraries.
-    ZSTD_SYS_USE_PKG_CONFIG = "1";
-    LIBGIT2_NO_VENDOR = "1";
-    LIBSSH2_SYS_USE_PKG_CONFIG = "1";
-  };
-
   preBuild = ''
     mkdocs build -d $name
   '';
diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
index 7bd43981a217..24d26d345d4f 100644
--- a/pkgs/by-name/kn/knope/package.nix
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -30,8 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
   ];
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeCheckInputs = [ git ];
   nativeInstallCheckInputs = [ versionCheckHook ];
 
diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 80ca5ba8053b..f15e8a24147d 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -37,7 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  env.LIBGIT2_NO_VENDOR = true;
 
   cargoHash = "sha256-GoyY4dSeDO3ue0c/5QdRGFFHegJID4DWGGbcuCAZeOc=";
 
diff --git a/pkgs/by-name/no/norgolith/package.nix b/pkgs/by-name/no/norgolith/package.nix
index e7817dc01713..1f8924665a89 100644
--- a/pkgs/by-name/no/norgolith/package.nix
+++ b/pkgs/by-name/no/norgolith/package.nix
@@ -34,11 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useNextest = true;
   buildAndTestSubdir = "core";
 
-  env = {
-    LIBGIT2_NO_VENDOR = true;
-    OPENSSL_NO_VENDOR = true;
-  };
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
index df77b27061a4..e4c6ba13d984 100644
--- a/pkgs/by-name/pe/pesde/package.nix
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-/jQmlkgWY6tqenwi/ceavGkz8BPwvx+DCzBjKA0w5ZU=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 1a2d0655e073..217503db7439 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -41,11 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    OPENSSL_NO_VENDOR = 1;
-  };
-
   # As the version is updated, the number of failed tests continues to grow.
   doCheck = false;
 
diff --git a/pkgs/by-name/pl/pls/package.nix b/pkgs/by-name/pl/pls/package.nix
index 8f552057b4ed..5bc4c28d9b5f 100644
--- a/pkgs/by-name/pl/pls/package.nix
+++ b/pkgs/by-name/pl/pls/package.nix
@@ -19,8 +19,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-eh0beK1UYf/Xe30wGxli6dfPKh875yTnOn7CCN2XTtI=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libgit2 ];
diff --git a/pkgs/by-name/pr/projectable/package.nix b/pkgs/by-name/pr/projectable/package.nix
index 0452b3d00f6f..fcff20e46bf9 100644
--- a/pkgs/by-name/pr/projectable/package.nix
+++ b/pkgs/by-name/pr/projectable/package.nix
@@ -33,11 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    OPENSSL_NO_VENDOR = true;
-  };
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
index c45bb039a86d..f2c93415de81 100644
--- a/pkgs/by-name/ra/rainfrog/package.nix
+++ b/pkgs/by-name/ra/rainfrog/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-/VFeLCC80ipTGuXcR0kihukCxtAt6ksLjnoZPwjy+w4=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
index 084eef11b8ea..1b6c2b042e41 100644
--- a/pkgs/by-name/sm/smeagol/package.nix
+++ b/pkgs/by-name/sm/smeagol/package.nix
@@ -34,12 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = "1";
-    LIBZ_SYS_STATIC = "0";
-    ZSTD_SYS_USE_PKG_CONFIG = "1";
-  };
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
diff --git a/pkgs/by-name/sp/spr/package.nix b/pkgs/by-name/sp/spr/package.nix
index b3fc3c1178bd..e7fe19bef95d 100644
--- a/pkgs/by-name/sp/spr/package.nix
+++ b/pkgs/by-name/sp/spr/package.nix
@@ -18,8 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-cQsxRrs/pBe/xmqpp5vi1VRJo8jCAufYJrMigxs/tWY=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
index 53671e8814df..18b14f22eb1d 100644
--- a/pkgs/by-name/st/starship-jj/package.nix
+++ b/pkgs/by-name/st/starship-jj/package.nix
@@ -15,8 +15,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-oisz3V3UDHvmvbA7+t5j7waN9NykMUWGOpEB5EkmYew=";
   };
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   cargoHash = "sha256-NNeovW27YSK/fO2DjAsJqBvebd43usCw7ni47cgTth8=";
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
index 8bd9614d8569..66c853a3e201 100644
--- a/pkgs/by-name/st/stax/package.nix
+++ b/pkgs/by-name/st/stax/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-ItRt0J2nR94nmg9L6Pion/OB7wW7mmMFE5CHZmr2Yvs=";
   };
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   postPatch = ''
     # Remove darwin linker override that breaks nix builds
     rm -f .cargo/config.toml
diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index b9d9c7d0891f..dbcffe66bc11 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -34,10 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
   ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
   postInstall = ''
     installManPage \
       target/manpages/teamtype.1 \
diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 78dbf072deb3..9b25cca236cc 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -27,10 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Le0rVPHgtEbB3UjqUXn3NWthI2cVGH28qZSJz0o6Vlg=";
 
-  env.OPENSSL_NO_VENDOR = 1;
-
-  env.LIBGIT2_NO_VENDOR = 1;
-
   buildInputs = [
     openssl
     libgit2
diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
index 24a06961af0a..d54894c8a9a6 100644
--- a/pkgs/by-name/wa/wallust/package.nix
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-XrIi+8p2OZ7O6MTgqKbgN/9gLUbvB7uN9Yr2X1BYHIU=";
 
-  env.LIBGIT2_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 73760cad450f..79e376c74b41 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -206,10 +206,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_DEBUG = "false";
 
     ALLOW_MISSING_LICENSES = true;
-    OPENSSL_NO_VENDOR = true;
-    LIBGIT2_NO_VENDOR = true;
-    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
     # Setting this environment variable allows to disable auto-updates
     # https://zed.dev/docs/development/linux#notes-for-packaging-zed
     ZED_UPDATE_EXPLANATION = "Zed has been installed using Nix. Auto-updates have thus been disabled.";
diff --git a/pkgs/by-name/ze/zee/package.nix b/pkgs/by-name/ze/zee/package.nix
index 61a6883a9d42..7fb00fb6f71c 100644
--- a/pkgs/by-name/ze/zee/package.nix
+++ b/pkgs/by-name/ze/zee/package.nix
@@ -38,8 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # grammars can be configured in a config file and installed with `zee --build`
     # see https://github.com/zee-editor/zee#syntax-highlighting
     ZEE_DISABLE_GRAMMAR_BUILD = 1;
-
-    LIBGIT2_NO_VENDOR = 1;
   };
 
   meta = {
