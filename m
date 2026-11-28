From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-26.05] deno: 2.8.3 -> 2.9.8"
Date: Sat, 28 Nov 2026 05:40:55 +0000
Message-ID: <594454.patch.a2f6dfcf8604@nixpkgs.nixlore.dev>
In-Reply-To: <594454@nixpkgs.nixlore.dev>
References: <594454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594454/commits/a2f6dfcf860463b6dd97373a5a2fad4d344e0513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix                 |  9 +++------
 .../de/deno/rusty-v8/c_additional_outputs.patch  | 16 ----------------
 pkgs/by-name/de/deno/rusty-v8/default.nix        |  7 +++----
 3 files changed, 6 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/c_additional_outputs.patch

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 17241dee161f..8274263ecb82 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -32,17 +32,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
-  version = "2.9.8";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "deno";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true; # required for tests
-    hash = "sha256-piJetMgFpg8xzEveqRQEq4kJINaLRDOrHp7Nd0z8wok=";
+    hash = "sha256-jOcIrZj+830XMZJcgTm0C4yDvk96dbW7RYGgyhLHS4Y=";
   };
 
-  cargoHash = "sha256-LNYXzS0oespQMeT/1fGcOvaDy5ErVeY7jUPL19OgeZ4=";
+  cargoHash = "sha256-QtCkmNXOrtl4T4NSESV7J3qiyKMwMOoa4oWfTZIJRMc=";
 
   patches = [
     ./patches/0002-tests-replace-hardcoded-paths.patch
@@ -85,7 +85,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "__vendored_zlib_ng"
-    "v8"
   ];
 
   # work around "error: unknown warning group '-Wunused-but-set-parameter'"
@@ -203,8 +202,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Wants to access /etc/resolv.conf: https://github.com/hickory-dns/hickory-dns/issues/2959
     "--skip=tests::test_userspace_resolver"
-    # We don't have a tmp dir with sticky bit during build
-    "--skip=util::temp::test::test_ensure_secure_temp_parent_rejects_non_sticky_writable_dir"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/by-name/de/deno/rusty-v8/c_additional_outputs.patch b/pkgs/by-name/de/deno/rusty-v8/c_additional_outputs.patch
deleted file mode 100644
index ba9ad143ea40..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/c_additional_outputs.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 11ddb4916..0bd001600 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -2827,10 +2827,6 @@ config("split_dwarf") {
-   # thinlto requires -gsplit-dwarf in ldflags.
-   if (use_thin_lto && !is_apple) {
-     ldflags = split_dwarf_flags
--  } else {
--    # .dwo files are generated when ThinLTO is not used.
--    c_additional_outputs =
--        [ "{{target_out_dir}}/{{label_name}}/{{source_name_part}}.dwo" ]
-   }
- }
- 
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index 4c77f87983ac..49aa0314a3f6 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -70,27 +70,26 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-v8";
-  version = "150.4.0";
+  version = "149.3.0";
 
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "rusty_v8";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-dzFIzoMgs5UmUcCnl2XiGBBjPnPuVhvT6JS56y+xvoo=";
+    hash = "sha256-hQfSDpdQBeQrOerXi+fI6mGCXkFH2ro90eWZX7xcwjA=";
   };
 
   patches = [
     ./librusty_v8_no_downloads.patch
     ./llvm22.patch
     ./gn_inputs_fix.patch
-    ./c_additional_outputs.patch
   ]
   ++ lib.optionals stdenv.targetPlatform.isDarwin [
     ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
   ];
 
-  cargoHash = "sha256-OSHGZLGO1UKf8HQVV9iH+XanCOJoc301UvoI8jXoygw=";
+  cargoHash = "sha256-ROz8f+o/OVNKSm4Hp1z4eCI2pmlNTUpBZ5447uvVXUk=";
 
   nativeBuildInputs = [
     llvmPackages.clang
