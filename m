From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] reaction: port patch for aarch64-linux nftables compat
Date: Thu, 28 May 2026 03:40:00 +0000
Message-ID: <525101.patch.1878b8943d75@nixpkgs.nixlore.dev>
In-Reply-To: <525101@nixpkgs.nixlore.dev>
References: <525101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525101/commits/1878b8943d756e62c725be65f5cf94f2e709292c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is merged upstream and can be reverted on the next update.

Fetchpatch does not work against framagit.org, which is why I vendored
the patch instead.

(cherry picked from commit 1a7b7c7ddff42c2b8f871e23c684fa629b9c96ef)
---
 .../nftables-aarch64-linux-compat.patch       | 33 +++++++++++++++++++
 pkgs/by-name/re/reaction/package.nix          |  6 ++++
 pkgs/by-name/re/reaction/plugins/default.nix  |  7 +++-
 3 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/re/reaction/nftables-aarch64-linux-compat.patch

diff --git a/pkgs/by-name/re/reaction/nftables-aarch64-linux-compat.patch b/pkgs/by-name/re/reaction/nftables-aarch64-linux-compat.patch
new file mode 100644
index 000000000000..bd25eb2122a4
--- /dev/null
+++ b/pkgs/by-name/re/reaction/nftables-aarch64-linux-compat.patch
@@ -0,0 +1,33 @@
+From 94fafae651077be5e7a6dfd29fc06327a2f218ed Mon Sep 17 00:00:00 2001
+From: ppom <reaction@ppom.me>
+Date: Thu, 28 May 2026 12:00:00 +0200
+Subject: [PATCH] nftables: fix compilation on aarch64-linux
+
+---
+ plugins/reaction-plugin-nftables/src/nft.rs | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/plugins/reaction-plugin-nftables/src/nft.rs b/plugins/reaction-plugin-nftables/src/nft.rs
+index c234f77..2ac49df 100644
+--- a/plugins/reaction-plugin-nftables/src/nft.rs
++++ b/plugins/reaction-plugin-nftables/src/nft.rs
+@@ -1,5 +1,6 @@
+ use std::{
+     ffi::{CStr, CString},
++    os::raw::c_char,
+     thread,
+ };
+ 
+@@ -71,7 +72,7 @@ struct NftCommand {
+     ret: oneshot::Sender<Result<String, String>>,
+ }
+ 
+-fn to_rust_string(c_ptr: *const i8) -> Option<String> {
++fn to_rust_string(c_ptr: *const c_char) -> Option<String> {
+     if c_ptr.is_null() {
+         None
+     } else {
+-- 
+GitLab
+
+
diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 8dba09fad8c8..4515bdc356dc 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   rustPlatform,
   fetchFromGitLab,
+  fetchpatch,
 
   versionCheckHook,
   installShellFiles,
@@ -23,6 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Y6scgbcwhg56SQ1DefNtdja+n89Gc5bJUHKHKn2EYwQ=";
   };
 
+  patches = [
+    # nftables: fix compilation on aarch64-linux; remove in 2.4.1
+    ./nftables-aarch64-linux-compat.patch
+  ];
+
   cargoHash = "sha256-NAcMpASvphAqjBjbAPWLG5qZbSgdaFC3GvU25exCS3g=";
 
   nativeBuildInputs = [ installShellFiles ];
diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
index c6a7fa124699..37be39a9bd2d 100644
--- a/pkgs/by-name/re/reaction/plugins/default.nix
+++ b/pkgs/by-name/re/reaction/plugins/default.nix
@@ -12,7 +12,12 @@
     rustPlatform.buildRustPackage (
       {
         pname = name;
-        inherit (reaction) version src cargoHash;
+        inherit (reaction)
+          version
+          src
+          patches
+          cargoHash
+          ;
         buildAndTestSubdir = "plugins/${name}";
 
         meta = {
