From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] rauthy: prepare the pinned FIDO metadata dataset offline
Date: Sat, 12 Sep 2026 12:36:47 +0000
Message-ID: <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/43f4b34b41505a65ee09cafc5c813ccc5c2cdf07
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release builds now require assets/fido_mds/dataset.bin, which upstream intentionally excludes from its source archive. Bootstrap upstream fido-mds-prep in the supported debug profile, then transform the hash-pinned FIDO Alliance blob without network access before compiling the release. Fixes the exact-head failures on Linux and Apple Silicon in hosted review run 37779469405.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 pkgs/by-name/ra/rauthy/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 34cf6a3bc05f..af3ce16fa9a6 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   fetchNpmDeps,
   rustPlatform,
   npmHooks,
@@ -45,6 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-uqJAfYL62R4GaDszaNloP3h1FNXZkxZfLAGBJk5zLmE=";
 
+  fidoMdsBlob = fetchurl {
+    name = "fido-mds-290.jwt";
+    url = "https://mds.fidoalliance.org/";
+    hash = "sha256-6LybO7BuGJMRht2pbZkm9T5FnHxHRj+6GrQwiRERABM=";
+  };
+
   preBuild = ''
     pushd src/wasm-modules
     wasm-pack build -d ../../frontend/src/wasm/spow --no-pack --out-name spow --features spow
@@ -53,6 +60,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pushd "$npmRoot"
     npm run build
     popd
+
+    # The release build embeds this dataset. Bootstrap the upstream prep tool
+    # in debug mode and transform the pinned blob without network access.
+    cargo run --offline --locked --jobs "$NIX_BUILD_CORES" --bin fido-mds-prep -- \
+      --source ${finalAttrs.fidoMdsBlob} --out assets/fido_mds/dataset.bin
   '';
 
   # Tests fail and appear unmaintained upstream.
