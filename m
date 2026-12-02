From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity_latest: fix build with stable's rustc
Date: Wed, 02 Dec 2026 17:13:19 +0000
Message-ID: <596712.patch.71a883cc345a@nixpkgs.nixlore.dev>
In-Reply-To: <596712@nixpkgs.nixlore.dev>
References: <596712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596712/commits/71a883cc345ac53f3005a16e9892a50a9a9d0ad3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-feature.patch                         | 34 +++++++++++++++++++
 .../ma/matrix-continuwuity_latest/package.nix |  8 +++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-continuwuity_latest/add-feature.patch

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/add-feature.patch b/pkgs/by-name/ma/matrix-continuwuity_latest/add-feature.patch
new file mode 100644
index 000000000000..411d30eff651
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/add-feature.patch
@@ -0,0 +1,34 @@
+diff --git a/src/api/mod.rs b/src/api/mod.rs
+index df050e7be..f536a0de9 100644
+--- a/src/api/mod.rs
++++ b/src/api/mod.rs
+@@ -1,6 +1,7 @@
+ #![type_length_limit = "16384"] //TODO: reduce me
+ #![recursion_limit = "256"] // My Giant Async Function
+ #![allow(clippy::toplevel_ref_arg)]
++#![feature(result_option_map_or_default)]
+
+ extern crate conduwuit_core as conduwuit;
+ extern crate conduwuit_service as service;
+diff --git a/src/database/mod.rs b/src/database/mod.rs
+index 020530219..6bba6bd7b 100644
+--- a/src/database/mod.rs
++++ b/src/database/mod.rs
+@@ -1,4 +1,5 @@
+ #![type_length_limit = "3072"]
++#![feature(result_option_map_or_default)]
+
+ extern crate conduwuit_core as conduwuit;
+ extern crate rust_rocksdb as rocksdb;
+diff --git a/src/service/mod.rs b/src/service/mod.rs
+index 5d7de067f..95f4020d2 100644
+--- a/src/service/mod.rs
++++ b/src/service/mod.rs
+@@ -1,6 +1,7 @@
+ #![type_length_limit = "8192"]
+ #![recursion_limit = "256"]
+ #![allow(refining_impl_trait)]
++#![feature(result_option_map_or_default)]
+
+ extern crate conduwuit_core as conduwuit;
+ extern crate conduwuit_database as database;
diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index a5326db53e0b..5b06737971ba 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -31,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-PBgDIyDM4kYk/Ni0yoXfN6rxHCBWbRYU+7VyXnmFKhE=";
 
+  patches = [
+    # continuwuity 26.11 relies on unstable features not in nixpkgs 26.05's rustc, so we patch
+    # the source to flip the feature flag back on
+    ./add-feature.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
@@ -47,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
     ROCKSDB_INCLUDE_DIR = "${finalAttrs.rocksdb}/include";
     ROCKSDB_LIB_DIR = "${finalAttrs.rocksdb}/lib";
+    # workaround allowing use of unstable Rust features even in stable toolchains
+    RUSTC_BOOTSTRAP = 1;
   };
 
   rocksdb = callPackage ./rocksdb.nix { }; # make used rocksdb version available (e.g., for backup scripts)
