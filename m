From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbo-unwrapped: 2.11.10 -> 2.11.13
Date: Wed, 18 Nov 2026 20:54:06 +0000
Message-ID: <590067.patch.3a2c9d46649f@nixpkgs.nixlore.dev>
In-Reply-To: <590067@nixpkgs.nixlore.dev>
References: <590067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590067/commits/3a2c9d46649f45613f57da7dda0e405570e73ea4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/vercel/turborepo/releases/tag/v2.11.13

diff: https://github.com/vercel/turborepo/compare/v2.11.10...v2.11.13
---
 .../turbo-unwrapped/fix-zig-global-cache-dir.patch | 14 --------------
 pkgs/by-name/tu/turbo-unwrapped/package.nix        | 13 +++----------
 2 files changed, 3 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/tu/turbo-unwrapped/fix-zig-global-cache-dir.patch

diff --git a/pkgs/by-name/tu/turbo-unwrapped/fix-zig-global-cache-dir.patch b/pkgs/by-name/tu/turbo-unwrapped/fix-zig-global-cache-dir.patch
deleted file mode 100644
index 6fc99cba3bbd..000000000000
--- a/pkgs/by-name/tu/turbo-unwrapped/fix-zig-global-cache-dir.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/crates/libghostty-vt-sys/build.rs b/crates/libghostty-vt-sys/build.rs
-index cae66722f5..ace098b2c1 100644
---- a/crates/libghostty-vt-sys/build.rs
-+++ b/crates/libghostty-vt-sys/build.rs
-@@ -174,8 +174,7 @@ fn build_vendored(link_mode: LinkMode) {
-         build
-             .arg("--system")
-             .arg(&zig_system_dir)
--            .arg("--global-cache-dir")
--            .arg(&zig_global_cache_dir);
-+            .env("ZIG_GLOBAL_CACHE_DIR", &zig_global_cache_dir);
-     }
- 
-     // Always pass an explicit macOS target so Zig uses the same deployment
diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 4e2cd59f9b35..1e048c1f0ab8 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -17,7 +17,7 @@
 }:
 let
   pname = "turbo-unwrapped";
-  version = "2.11.10";
+  version = "2.11.13";
 
   ghostty-src = fetchFromGitHub {
     owner = "ghostty-org";
@@ -33,17 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "vercel";
     repo = "turborepo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AK1I+bf0IUFLlcctcyUVmK1XChzC3IUL3noUvXC9Tpc=";
+    hash = "sha256-OoQfMDSp1EE9J2M9Yel1FsXuQwxTLFqR02NQQ6PkYF4=";
   };
 
-  patches = [
-    # Zig has removed the ability to use `--global-cache-dir` with
-    # `zig build`. It only allows the global cache dir to be passed
-    # with `ZIG_GLOBAL_CACHE_DIR`.
-    ./fix-zig-global-cache-dir.patch
-  ];
-
-  cargoHash = "sha256-HOzHVpDud/4BIYL2VMiPTFdi4ISz0jdC5U0VLJXnH/U=";
+  cargoHash = "sha256-SxMcMDWrIqwVFJWTXCFVYlKmtm8kQMtCq3BNpEI4wxE=";
 
   nativeBuildInputs = [
     capnproto
