From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart_1: 1.2.2 -> 1.2.3
Date: Fri, 04 Dec 2026 22:36:00 +0000
Message-ID: <597705.patch.b2c74b615b47@nixpkgs.nixlore.dev>
In-Reply-To: <597705@nixpkgs.nixlore.dev>
References: <597705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597705/commits/b2c74b615b4779a4c34f497ec9de8dbfe5bde35e
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.2.3
* diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.2...v1.2.3
* upstream has decided to use `deps:` syntax [0] with `foundationdb`. All
  packages built with `rustPlatform.buildRustPackage` use `cargo-auditable`,
  so when `cargo metadata` is invoked. Cargo feature resolution fails.
  This is a known issue with `cargo-auditable` [2], and root cause identified
  in `Cargo` [1] (3.5 years ago).
* workaround is similar to https://github.com/NixOS/nixpkgs/pull/575504
  by introducing `foundationdb` as alias

Related to:
 [0] https://github.com/stalwartlabs/stalwart/compare/v1.2.2...v1.2.3#diff-763541ed43f28ea1e62da502d8b90f324aa31695099c86ab60985207d548e1d3R77
 [1] https://github.com/rust-lang/cargo/issues/12336
 [2] https://github.com/rust-secure-code/cargo-auditable/issues/124
---
 ...e-foundationdb-feature-for-auditable-builds.patch | 12 ++++++++++++
 pkgs/by-name/st/stalwart_1/package.nix               | 11 +++++++----
 2 files changed, 19 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch

diff --git a/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch b/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch
new file mode 100644
index 000000000000..d5719b8e42e2
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/001-expose-foundationdb-feature-for-auditable-builds.patch
@@ -0,0 +1,12 @@
+diff --git a/crates/store/Cargo.toml b/crates/store/Cargo.toml
+index e5df1832c..e8d4a1ecc 100644
+--- a/crates/store/Cargo.toml
++++ b/crates/store/Cargo.toml
+@@ -72,6 +72,7 @@ rocks = ["dep:rocksdb", "dep:rayon", "dep:num_cpus"]
+ sqlite = ["dep:rusqlite", "dep:rayon", "dep:r2d2", "dep:num_cpus", "dep:lru-cache"]
+ postgres = ["dep:tokio-postgres", "dep:deadpool", "dep:deadpool-postgres", "dep:hashbrown", "dep:tokio-rustls", "dep:rustls", "dep:rustls-pki-types", "dep:x509-parser", "dep:futures", "dep:bytes"]
+ mysql = ["dep:mysql_async", "dep:futures"]
++foundationdb = ["foundation-c"]
+ foundation = ["dep:futures"]
+ foundation-native = ["foundation", "dep:fdb"]
+ foundation-c = ["foundation", "dep:foundationdb", "dep:foundationdb-sys", "dep:libc"]
diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index f7fc858aa5bc..955b6fb6c007 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.2.2";
+  version = "1.2.3";
 
   __structuredAttrs = true;
 
@@ -30,10 +30,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FVIOEftgj4lLESkYRrcEqFTkPUZAgGU8jD8D6itPFZg=";
+    hash = "sha256-ulcY/6s7FC07bcAGhHRRquGmuh8Kbt8obEng/jJctfE=";
   };
 
-  cargoHash = "sha256-OtyYiYoRRyxQ1zuWei0ELlaprg+QfQtEUGEB9tcKhqo=";
+  patches = [
+    ./001-expose-foundationdb-feature-for-auditable-builds.patch
+  ];
+
+  cargoHash = "sha256-/x+DppoqNjKG2lUXRumUHYwcbfsx9Nbe1A97wc1TFv4=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
@@ -87,7 +91,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "-p"
     "stalwart"
   ];
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   # Since 0.16.27 -> 1.0.0, tests have been deleted from upstream and only accessible in a private repository [1].
   # Therefore, removing all code related to setting up test infra to clean up module, and disable doCheck.
