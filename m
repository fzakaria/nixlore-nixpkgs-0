From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyfmt: 0.10.0 -> 0.11.0
Date: Tue, 14 Oct 2025 03:59:00 +0000
Message-ID: <451857.patch.79c4767d5c90@nixpkgs.nixlore.dev>
In-Reply-To: <451857@nixpkgs.nixlore.dev>
References: <451857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451857/commits/79c4767d5c90ac458d67523f68404a9baaa12eed
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-remove-dependency-on-git.patch       | 35 ++++++-------------
 pkgs/by-name/ru/rubyfmt/package.nix           | 15 ++++----
 2 files changed, 20 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch b/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
index d7e3b90ab79f..23a355c60343 100644
--- a/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
+++ b/pkgs/by-name/ru/rubyfmt/0002-remove-dependency-on-git.patch
@@ -1,20 +1,9 @@
-From 3bbc396c4ddc8a5e26f7776155bb366c8d47c440 Mon Sep 17 00:00:00 2001
-From: Bob van der Linden <bobvanderlinden@gmail.com>
-Date: Thu, 9 Feb 2023 16:55:00 +0100
-Subject: [PATCH 2/2] remove dependency on git
-
----
- librubyfmt/build.rs | 35 +++--------------------------------
- 1 file changed, 3 insertions(+), 32 deletions(-)
-
-diff --git a/librubyfmt/build.rs b/librubyfmt/build.rs
-index ef94c09..4668785 100644
 --- a/librubyfmt/build.rs
 +++ b/librubyfmt/build.rs
-@@ -26,27 +26,9 @@ fn main() -> Output {
-     let path = std::env::current_dir()?;
+@@ -33,27 +33,9 @@
+     let path = env::current_dir()?;
      let ruby_checkout_path = path.join("ruby_checkout");
- 
+
 -    let old_checkout_sha = if ruby_checkout_path.join(ripper).exists() {
 -        Some(get_ruby_checkout_sha())
 -    } else {
@@ -22,7 +11,7 @@ index ef94c09..4668785 100644
 -    };
 -
 -    let _ = Command::new("git")
--        .args(&["submodule", "update", "--init"])
+-        .args(["submodule", "update", "--init"])
 -        .status();
 -
 -    let new_checkout_sha = get_ruby_checkout_sha();
@@ -39,17 +28,18 @@ index ef94c09..4668785 100644
 +    make_configure(&ruby_checkout_path)?;
 +    run_configure(&ruby_checkout_path)?;
 +    build_ruby(&ruby_checkout_path)?;
- 
-     cc::Build::new()
-         .file("src/rubyfmt.c")
-@@ -152,14 +134,3 @@ fn check_process_success(command: &str, code: ExitStatus) -> Output {
+
+     let arch = extract_ruby_arch(&ruby_checkout_path);
+
+@@ -225,15 +207,3 @@
+         Err(format!("Command {} failed with: {}", command, code).into())
      }
  }
- 
+-
 -fn get_ruby_checkout_sha() -> String {
 -    String::from_utf8(
 -        Command::new("git")
--            .args(&["rev-parse", "HEAD"])
+-            .args(["rev-parse", "HEAD"])
 -            .current_dir("./ruby_checkout")
 -            .output()
 -            .expect("git rev-parse shouldn't fail")
@@ -57,6 +47,3 @@ index ef94c09..4668785 100644
 -    )
 -    .expect("output should be valid utf8")
 -}
--- 
-2.39.1
-
diff --git a/pkgs/by-name/ru/rubyfmt/package.nix b/pkgs/by-name/ru/rubyfmt/package.nix
index c7df49763b0c..e9c7b90ab385 100644
--- a/pkgs/by-name/ru/rubyfmt/package.nix
+++ b/pkgs/by-name/ru/rubyfmt/package.nix
@@ -14,17 +14,18 @@
   libxcrypt,
   libyaml,
   rust-jemalloc-sys-unprefixed,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rubyfmt";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "fables-tales";
     repo = "rubyfmt";
-    tag = "v${version}";
-    hash = "sha256-IIHPU6iwFwQ5cOAtOULpMSjexFtTelSd/LGLuazdmUo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wGvfmBm2GNXASXc//K2JOrn/iUdlbA5dDReNJ+NqjDM=";
     fetchSubmodules = true;
   };
 
@@ -61,7 +62,7 @@ rustPlatform.buildRustPackage rec {
     ./0003-ignore-warnings.patch
   ];
 
-  cargoHash = "sha256-8LgAHznxU30bbK8ivNamVD3Yi2pljgpqJg2WC0nxftk=";
+  cargoHash = "sha256-jJa/6TKwTTN3xOBuUy+YdwKOJbtYVrmlHgMyqPCVqVs=";
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fdeclspec";
 
@@ -69,6 +70,8 @@ rustPlatform.buildRustPackage rec {
     mv $out/bin/rubyfmt{-main,}
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Ruby autoformatter";
     homepage = "https://github.com/fables-tales/rubyfmt";
@@ -77,4 +80,4 @@ rustPlatform.buildRustPackage rec {
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "rubyfmt";
   };
-}
+})
