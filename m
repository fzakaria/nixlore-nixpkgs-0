From: "Mark Mulder" <markmulder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyfmt: 0.11.0 -> 0.13.0
Date: Wed, 13 May 2026 16:00:59 +0000
Message-ID: <519834.patch.35b99305ad7e@nixpkgs.nixlore.dev>
In-Reply-To: <519834@nixpkgs.nixlore.dev>
References: <519834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519834/commits/35b99305ad7e61f9f0cd9c94020008eb5df97e5c
X-GitHub-Login: bittersweet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-remove-dependency-on-git.patch       | 49 -------------------
 .../ru/rubyfmt/0003-ignore-warnings.patch     | 21 --------
 pkgs/by-name/ru/rubyfmt/package.nix           | 34 +++++--------
 3 files changed, 13 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
 delete mode 100644 pkgs/by-name/ru/rubyfmt/0003-ignore-warnings.patch

diff --git a/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch b/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
deleted file mode 100644
index 23a355c60343..000000000000
--- a/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
+++ /dev/null
@@ -1,49 +0,0 @@
---- a/librubyfmt/build.rs
-+++ b/librubyfmt/build.rs
-@@ -33,27 +33,9 @@
-     let path = env::current_dir()?;
-     let ruby_checkout_path = path.join("ruby_checkout");
-
--    let old_checkout_sha = if ruby_checkout_path.join(ripper).exists() {
--        Some(get_ruby_checkout_sha())
--    } else {
--        None
--    };
--
--    let _ = Command::new("git")
--        .args(["submodule", "update", "--init"])
--        .status();
--
--    let new_checkout_sha = get_ruby_checkout_sha();
--
--    // Only rerun this build if the ruby_checkout has changed
--    match old_checkout_sha {
--        Some(old_sha) if old_sha == new_checkout_sha => {}
--        _ => {
--            make_configure(&ruby_checkout_path)?;
--            run_configure(&ruby_checkout_path)?;
--            build_ruby(&ruby_checkout_path)?;
--        }
--    }
-+    make_configure(&ruby_checkout_path)?;
-+    run_configure(&ruby_checkout_path)?;
-+    build_ruby(&ruby_checkout_path)?;
-
-     let arch = extract_ruby_arch(&ruby_checkout_path);
-
-@@ -225,15 +207,3 @@
-         Err(format!("Command {} failed with: {}", command, code).into())
-     }
- }
--
--fn get_ruby_checkout_sha() -> String {
--    String::from_utf8(
--        Command::new("git")
--            .args(["rev-parse", "HEAD"])
--            .current_dir("./ruby_checkout")
--            .output()
--            .expect("git rev-parse shouldn't fail")
--            .stdout,
--    )
--    .expect("output should be valid utf8")
--}
diff --git a/pkgs/by-name/ru/rubyfmt/0003-ignore-warnings.patch b/pkgs/by-name/ru/rubyfmt/0003-ignore-warnings.patch
deleted file mode 100644
index 6c46ebb06087..000000000000
--- a/pkgs/by-name/ru/rubyfmt/0003-ignore-warnings.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git i/librubyfmt/build.rs w/librubyfmt/build.rs
-index 296b749..941a4ca 100644
---- i/librubyfmt/build.rs
-+++ w/librubyfmt/build.rs
-@@ -166,6 +166,7 @@ fn run_configure(ruby_checkout_path: &Path) -> Output {
-         command
-             .arg("--target=aarch64-unknown-linux-gnu")
-             .arg("--host=x86_64")
-+            .arg("--disable-werror")
-             .env("CC", "aarch64-linux-gnu-gcc")
-             .env("AR", "aarch64-linux-gnu-ar")
-             .env("RANLIB", "aarch64-linux-gnu-ranlib");
-diff --git i/librubyfmt/src/lib.rs w/librubyfmt/src/lib.rs
-index 9b94b5f..b78e99f 100644
---- i/librubyfmt/src/lib.rs
-+++ w/librubyfmt/src/lib.rs
-@@ -1,4 +1,3 @@
--#![deny(warnings, missing_copy_implementations)]
- #![allow(clippy::upper_case_acronyms, clippy::enum_variant_names)]
- 
- use serde::de::value;
\ No newline at end of file
diff --git a/pkgs/by-name/ru/rubyfmt/package.nix b/pkgs/by-name/ru/rubyfmt/package.nix
index e9c7b90ab385..67e99d694a48 100644
--- a/pkgs/by-name/ru/rubyfmt/package.nix
+++ b/pkgs/by-name/ru/rubyfmt/package.nix
@@ -13,19 +13,19 @@
   libunwind,
   libxcrypt,
   libyaml,
-  rust-jemalloc-sys-unprefixed,
+  rust-jemalloc-sys,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rubyfmt";
-  version = "0.11.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "fables-tales";
     repo = "rubyfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wGvfmBm2GNXASXc//K2JOrn/iUdlbA5dDReNJ+NqjDM=";
+    hash = "sha256-Pzv51KUvDi9MyOOj/RiJus91JzU5M2IhHDoxUS4cN2I=";
     fetchSubmodules = true;
   };
 
@@ -34,13 +34,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     automake
     bison
     ruby
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
     zlib
     libxcrypt
     libyaml
-    rust-jemalloc-sys-unprefixed
+    rust-jemalloc-sys
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     readline
@@ -48,23 +49,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libunwind
   ];
 
-  preConfigure = ''
-    pushd librubyfmt/ruby_checkout
-    autoreconf --install --force --verbose
-    ./configure
-    popd
-  '';
-
-  cargoPatches = [
-    # Avoid checking whether ruby gitsubmodule is up-to-date.
-    ./0002-remove-dependency-on-git.patch
-    # Avoid failing on unused variable warnings.
-    ./0003-ignore-warnings.patch
-  ];
+  cargoHash = "sha256-Y7W3zwbScdZd+4W75od3CpwKWSxe1Bk2u2QEzgDUn/Y=";
 
-  cargoHash = "sha256-jJa/6TKwTTN3xOBuUy+YdwKOJbtYVrmlHgMyqPCVqVs=";
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fdeclspec";
+  env = {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fdeclspec";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    "BINDGEN_EXTRA_CLANG_ARGS_${stdenv.hostPlatform.rust.rustcTarget}" =
+      "-isystem ${stdenv.cc.libc.dev}/include";
+  };
 
   preFixup = ''
     mv $out/bin/rubyfmt{-main,}
@@ -77,7 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/fables-tales/rubyfmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bobvanderlinden ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "rubyfmt";
   };
 })
