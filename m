From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-binutils: fix `mismatched_lifetime_syntaxes`
Date: Tue, 26 Aug 2025 21:24:26 +0000
Message-ID: <437275.patch.fd4598c999ff@nixpkgs.nixlore.dev>
In-Reply-To: <437275@nixpkgs.nixlore.dev>
References: <437275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437275/commits/fd4598c999ff1cfd7a791e351131e66d8161f013
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mismatched_lifetime_syntaxes.patch        | 35 +++++++++++++++++++
 pkgs/by-name/ca/cargo-binutils/package.nix    |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-binutils/mismatched_lifetime_syntaxes.patch

diff --git a/pkgs/by-name/ca/cargo-binutils/mismatched_lifetime_syntaxes.patch b/pkgs/by-name/ca/cargo-binutils/mismatched_lifetime_syntaxes.patch
new file mode 100644
index 000000000000..6c5d352c100e
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-binutils/mismatched_lifetime_syntaxes.patch
@@ -0,0 +1,35 @@
+diff --git a/src/lib.rs b/src/lib.rs
+index ef4e6ab..ea05090 100644
+--- a/src/lib.rs
++++ b/src/lib.rs
+@@ -144,7 +144,7 @@ impl<'a> BuildType<'a> {
+     }
+ }
+ 
+-fn args(tool: Tool, examples: Option<&str>) -> ArgMatches {
++fn args(tool: Tool, examples: Option<&str>) -> ArgMatches<'_> {
+     let name = tool.name();
+     let about = format!(
+         "Proxy for the `llvm-{}` tool shipped with the Rust toolchain.",
+diff --git a/src/postprocess.rs b/src/postprocess.rs
+index 11eb8de..d2e0fad 100644
+--- a/src/postprocess.rs
++++ b/src/postprocess.rs
+@@ -7,7 +7,7 @@ use regex::{Captures, Regex};
+ // UTF-8 then we don't touch it.
+ 
+ // This pass demangles *all* the Rust symbols in the input
+-pub fn demangle(bytes: &[u8]) -> Cow<[u8]> {
++pub fn demangle(bytes: &[u8]) -> Cow<'_, [u8]> {
+     let re = Regex::new(r#"_Z.+?E\b"#).expect("BUG: Malformed Regex");
+ 
+     if let Ok(text) = str::from_utf8(bytes) {
+@@ -23,7 +23,7 @@ pub fn demangle(bytes: &[u8]) -> Cow<[u8]> {
+ }
+ 
+ // This pass turns the addresses in the output of `size -A` into hexadecimal format
+-pub fn size(bytes: &[u8]) -> Cow<[u8]> {
++pub fn size(bytes: &[u8]) -> Cow<'_, [u8]> {
+     if let Ok(text) = str::from_utf8(bytes) {
+         let mut s = text
+             .lines()
diff --git a/pkgs/by-name/ca/cargo-binutils/package.nix b/pkgs/by-name/ca/cargo-binutils/package.nix
index 98f18898b19a..9d36bffd4f74 100644
--- a/pkgs/by-name/ca/cargo-binutils/package.nix
+++ b/pkgs/by-name/ca/cargo-binutils/package.nix
@@ -15,6 +15,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-QdW0HiVhKFuXj7hWZw1lkrFmvVIqbeMKRF2qnBX9wRI=";
 
+  patches = [
+    ./mismatched_lifetime_syntaxes.patch
+  ];
+
   meta = {
     description = "Cargo subcommands to invoke the LLVM tools shipped with the Rust toolchain";
     longDescription = ''
