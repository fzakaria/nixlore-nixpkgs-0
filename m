From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-ld: 2.0.4 -> 2.0.5
Date: Wed, 16 Jul 2025 09:19:54 +0000
Message-ID: <425731.patch.d709e7915788@nixpkgs.nixlore.dev>
In-Reply-To: <425731@nixpkgs.nixlore.dev>
References: <425731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425731/commits/d709e7915788297f013d382b3c821f7d5187b21a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-ld: 2.0.4 -> 2.0.5
---
 pkgs/by-name/ni/nix-ld/package.nix     |  9 +++----
 pkgs/by-name/ni/nix-ld/rust-1.88.patch | 33 --------------------------
 2 files changed, 3 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nix-ld/rust-1.88.patch

diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
index dd659a0aeebc..c82819d3554e 100644
--- a/pkgs/by-name/ni/nix-ld/package.nix
+++ b/pkgs/by-name/ni/nix-ld/package.nix
@@ -8,20 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nix-ld";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-ld";
     rev = version;
-    hash = "sha256-ULoitJD5bMu0pFvh35cY5EEYywxj4e2fYOpqZwKB1lk=";
+    hash = "sha256-7ev9V128h7ZWi9JsFje6X1OzE5maJfmBMkxohxQysOA=";
   };
 
-  # Submitted upstream: https://github.com/nix-community/nix-ld/pull/169
-  patches = [ ./rust-1.88.patch ];
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-cDbszVjZcomag0HZvXM+17SjDiGS07iPj78zgsXstHc=";
+  cargoHash = "sha256-YR7j2dvZHMBUe0lW7GYFxJV11ZM+gX13NHj2uf3UEbQ=";
 
   hardeningDisable = [ "stackprotector" ];
 
diff --git a/pkgs/by-name/ni/nix-ld/rust-1.88.patch b/pkgs/by-name/ni/nix-ld/rust-1.88.patch
deleted file mode 100644
index dac1fcfa1c8b..000000000000
--- a/pkgs/by-name/ni/nix-ld/rust-1.88.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/src/arch.rs b/src/arch.rs
-index a998697..45ec2cb 100644
---- a/src/arch.rs
-+++ b/src/arch.rs
-@@ -140,7 +140,7 @@ cfg_match! {
-     target_arch = "x86_64" => {
-         pub const ENTRY_TRAMPOLINE: Option<unsafe extern "C" fn() -> !> = Some(entry_trampoline);
- 
--        #[naked]
-+        #[unsafe(naked)]
-         unsafe extern "C" fn entry_trampoline() -> ! {
-             core::arch::naked_asm!(
-                 "lea r10, [rip + {context}]",
-@@ -159,7 +159,7 @@ cfg_match! {
-     target_arch = "aarch64" => {
-         pub const ENTRY_TRAMPOLINE: Option<unsafe extern "C" fn() -> !> = Some(entry_trampoline);
- 
--        #[naked]
-+        #[unsafe(naked)]
-         unsafe extern "C" fn entry_trampoline() -> ! {
-             core::arch::naked_asm!(
-                 "adrp x8, {context}",
-diff --git a/src/sys.rs b/src/sys.rs
-index 109d809..bf085d9 100644
---- a/src/sys.rs
-+++ b/src/sys.rs
-@@ -181,6 +181,5 @@ pub fn new_slice_leak(size: usize) -> Option<&'static mut [u8]> {
- 
- #[cfg(not(test))]
- #[lang = "eh_personality"]
--#[no_mangle]
- pub extern fn rust_eh_personality() {
- }
