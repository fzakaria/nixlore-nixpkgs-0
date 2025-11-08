From: "RienkMarsman" <rienk.marsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dioxus-cli: 0.6.3 -> 0.7.1
Date: Sat, 08 Nov 2025 14:31:57 +0000
Message-ID: <459768.patch.2dc4add94ab3@nixpkgs.nixlore.dev>
In-Reply-To: <459768@nixpkgs.nixlore.dev>
References: <459768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459768/commits/2dc4add94ab3ab7120ef3582f0f36033f51adcc7
X-GitHub-Login: RienkMarsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove patch for wasm-opt target dir (fixed upstream)
- Remove 'optimizations' build feature (no longer exists)
- Remove postPatch for wasm-opt-sys (no longer needed)
---
 .../dioxus-cli/fix-wasm-opt-target-dir.patch  | 11 ----------
 pkgs/by-name/di/dioxus-cli/package.nix        | 21 ++++---------------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/di/dioxus-cli/fix-wasm-opt-target-dir.patch

diff --git a/pkgs/by-name/di/dioxus-cli/fix-wasm-opt-target-dir.patch b/pkgs/by-name/di/dioxus-cli/fix-wasm-opt-target-dir.patch
deleted file mode 100644
index 1b1b9763235f..000000000000
--- a/pkgs/by-name/di/dioxus-cli/fix-wasm-opt-target-dir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/build/bundle.rs
-+++ b/src/build/bundle.rs
-@@ -334,7 +334,7 @@ impl AppBundle {
-                 // Only run wasm-opt if the feature is enabled
-                 // Wasm-opt has an expensive build script that makes it annoying to keep enabled for iterative dev
-                 // We put it behind the "wasm-opt" feature flag so that it can be disabled when iterating on the cli
--                self.run_wasm_opt(&self.build.exe_dir())?;
-+                self.run_wasm_opt(&self.build.wasm_bindgen_out_dir())?;
- 
-                 // Write the index.html file with the pre-configured contents we got from pre-rendering
-                 std::fs::write(
diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 15c1311c9739..e0cb2e48786f 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -14,23 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dioxus-cli";
-  version = "0.6.3";
+  version = "0.7.1";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-wuIJq+UN1q5qYW4TXivq93C9kZiPHwBW5Ty2Vpik2oY=";
+    hash = "sha256-tPymoJJvz64G8QObLkiVhnW0pBV/ABskMdq7g7o9f1A=";
   };
 
-  cargoHash = "sha256-L9r/nJj0Rz41mg952dOgKxbDS5u4zGEjSA3EhUHfGIk=";
-  cargoPatches = [
-    # TODO: Remove once https://github.com/DioxusLabs/dioxus/issues/3659 is fixed upstream.
-    ./fix-wasm-opt-target-dir.patch
-  ];
+  cargoHash = "sha256-mgscu6mJWinB8WXLnLNq/JQnRpHRJKMQXnMwECz1vwc=";
 
-  buildFeatures = [
-    "no-downloads"
-    "optimizations"
-  ];
+  buildFeatures = [ "no-downloads" ];
 
   nativeBuildInputs = [
     pkg-config
@@ -41,12 +34,6 @@ rustPlatform.buildRustPackage rec {
 
   OPENSSL_NO_VENDOR = 1;
 
-  # wasm-opt-sys build.rs tries to verify C++17 support, but the check appears to be faulty.
-  postPatch = ''
-    substituteInPlace $cargoDepsCopy/wasm-opt-sys-*/build.rs \
-      --replace-fail 'check_cxx17_support()?;' '// check_cxx17_support()?;'
-  '';
-
   nativeCheckInputs = [ rustfmt ];
 
   checkFlags = [
