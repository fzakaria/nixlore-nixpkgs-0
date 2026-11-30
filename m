From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-pgrx_0_20_1: init at 0.20.1
Date: Mon, 30 Nov 2026 10:06:02 +0000
Message-ID: <595493.patch.78072d445130@nixpkgs.nixlore.dev>
In-Reply-To: <595493@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493/commits/78072d4451304964a806c58dc37cd388ee184677
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../rust/cargo-pgrx/buildPgrxExtension.nix    | 20 +++++++++++++++++++
 .../tools/rust/cargo-pgrx/default.nix         | 10 ++++++++++
 .../tools/rust/cargo-pgrx/pinned.nix          |  6 ++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 37 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index df4cc7fa1202..2b9e65c35a1d 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -28,6 +28,8 @@
 # SOFTWARE.
 
 {
+  clang,
+  fetchpatch,
   lib,
   pkg-config,
   rustPlatform,
@@ -121,6 +123,15 @@ lib.extendMkDerivation {
         pg_ctl stop
       '';
 
+      # TODO: https://github.com/pgcentralfoundation/pgrx/pull/2530
+      # pgrx >= 0.20 refuses to build with stdenv's -frandom-seed
+      randomSeedPatch = fetchpatch {
+        name = "pgrx-c-macros-accept-frandom-seed.patch";
+        url = "https://github.com/pgcentralfoundation/pgrx/commit/b0ceac8748348502158aa2fc370f3362aa1be131.patch";
+        stripLen = 1;
+        hash = "sha256-t0XuonA41ej3r4dj8yC1Qcl6g/fPwNBaTuqF7m3XdrM=";
+      };
+
       cargoPgrxFlags' = lib.escapeShellArgs cargoPgrxFlags;
     in
     {
@@ -128,6 +139,14 @@ lib.extendMkDerivation {
 
       buildInputs = (args.buildInputs or [ ]);
 
+      postPatch =
+        lib.optionalString (lib.versionAtLeast cargo-pgrx.version "0.20") ''
+          for dir in "$cargoDepsCopy"/source-registry-*/pgrx-c-macros-*; do
+            patch -p1 -d "$dir" < ${randomSeedPatch}
+          done
+        ''
+        + args.postPatch or "";
+
       nativeBuildInputs =
         (args.nativeBuildInputs or [ ])
         ++ [
@@ -182,6 +201,7 @@ lib.extendMkDerivation {
         PGRX_PG_SYS_SKIP_BINDING_REWRITE = "1";
         CARGO_BUILD_INCREMENTAL = "false";
         RUST_BACKTRACE = "full";
+        CLANG_PATH = "${lib.getBin clang.cc}/bin/clang";
       };
 
       checkNoDefaultFeatures = true;
diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 3904e4f6f750..68c260cb6fc3 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -1,5 +1,6 @@
 {
   fetchCrate,
+  gitMinimal,
   lib,
   openssl,
   zstd,
@@ -37,6 +38,10 @@ let
         zstd
       ];
 
+      nativeCheckInputs = lib.optionals (lib.versionAtLeast version "0.20") [
+        gitMinimal
+      ];
+
       preCheck = ''
         export PGRX_HOME=$(mktemp -d)
       '';
@@ -50,6 +55,11 @@ let
         "--skip=command::upgrade::tests::find_package_manifest_in_workspace"
         "--skip=command::upgrade::tests::process_workspace_manifest"
         "--skip=command::upgrade::tests::process_workspace_package_manifest"
+      ]
+      ++ lib.optionals (lib.versionAtLeast version "0.20") [
+        # requires tools/pgrx-collect-partial-bundle.sh, which is not in the crate
+        "--skip=a_collected_partial_bundle_supplies_headers_to_the_build"
+        "--skip=read_only_headers_are_collected"
       ];
 
       meta = {
diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
index cda44b2eb2c6..65bf13362e64 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
@@ -41,4 +41,10 @@
     hash = "sha256-ePwf0BrzjZGlYda8OBIZ15QBTtbDEu7I69lF/llA1v4=";
     cargoHash = "sha256-ZUxcx6AXzv5IahiKl3YfqPh9A9PL/QbL6qcGBdp/hNc=";
   };
+
+  cargo-pgrx_0_20_1 = {
+    version = "0.20.1";
+    hash = "sha256-VH1tfvWr54Bp4VGsyjuEdfE1TW0tgvhCCQiDTH2dQ2A=";
+    cargoHash = "sha256-SVOezOIQwhr9otRQ6vFZaMw0Dywjc8XccmUrIjXj6/I=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 093dbae5fca2..3808b2864db0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3722,6 +3722,7 @@ with pkgs;
     cargo-pgrx_0_19_0
     cargo-pgrx_0_19_1
     cargo-pgrx_0_19_4
+    cargo-pgrx_0_20_1
     cargo-pgrx
     ;
 
