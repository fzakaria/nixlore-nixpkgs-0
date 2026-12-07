From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart_1: 1.2.3 -> 1.2.4
Date: Mon, 07 Dec 2026 17:21:39 +0000
Message-ID: <598834.patch.baeb4119f42a@nixpkgs.nixlore.dev>
In-Reply-To: <598834@nixpkgs.nixlore.dev>
References: <598834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598834/commits/baeb4119f42ab63fa61cff692a077544ec460cec
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* drop patch as this has been resolved upstream [1,2]
* diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.3...v1.2.4
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.2.4

Related to:
 [1] https://support.stalw.art/t/stalwart-v1-2-3-project-fails-to-build-with-cargo-auditable/2744/3?u=debtquity
 [2] https://github.com/stalwartlabs/stalwart/blob/efe45e298babd96a7c20118bdb465990ff73a754/crates/store/Cargo.toml#L77
---
 ...e-foundationdb-feature-for-auditable-builds.patch | 12 ------------
 pkgs/by-name/st/stalwart_1/package.nix               | 10 +++-------
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch

diff --git a/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch b/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch
deleted file mode 100644
index d5719b8e42e2..000000000000
--- a/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/crates/store/Cargo.toml b/crates/store/Cargo.toml
-index e5df1832c..e8d4a1ecc 100644
---- a/crates/store/Cargo.toml
-+++ b/crates/store/Cargo.toml
-@@ -72,6 +72,7 @@ rocks = ["dep:rocksdb", "dep:rayon", "dep:num_cpus"]
- sqlite = ["dep:rusqlite", "dep:rayon", "dep:r2d2", "dep:num_cpus", "dep:lru-cache"]
- postgres = ["dep:tokio-postgres", "dep:deadpool", "dep:deadpool-postgres", "dep:hashbrown", "dep:tokio-rustls", "dep:rustls", "dep:rustls-pki-types", "dep:x509-parser", "dep:futures", "dep:bytes"]
- mysql = ["dep:mysql_async", "dep:futures"]
-+foundationdb = ["foundation-c"]
- foundation = ["dep:futures"]
- foundation-native = ["foundation", "dep:fdb"]
- foundation-c = ["foundation", "dep:foundationdb", "dep:foundationdb-sys", "dep:libc"]
diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index 955b6fb6c007..d731cdb74fdb 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.2.3";
+  version = "1.2.4";
 
   __structuredAttrs = true;
 
@@ -30,14 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ulcY/6s7FC07bcAGhHRRquGmuh8Kbt8obEng/jJctfE=";
+    hash = "sha256-bppWkXSE4sbDEcv5iOP/MJfov0PP3QLcKF+wxk1sf0c=";
   };
 
-  patches = [
-    ./001-expose-foundationdb-feature-for-auditable-builds.patch
-  ];
-
-  cargoHash = "sha256-/x+DppoqNjKG2lUXRumUHYwcbfsx9Nbe1A97wc1TFv4=";
+  cargoHash = "sha256-gLD4CWx53wsktQVZ9eZ1S8XeW9CwDSXWvRkbO9J+Kck=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
