From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: 0.37.2 -> 0.38.0
Date: Tue, 01 Dec 2026 04:06:22 +0000
Message-ID: <595933.patch.f8aa3b476866@nixpkgs.nixlore.dev>
In-Reply-To: <595933@nixpkgs.nixlore.dev>
References: <595933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595933/commits/f8aa3b476866d9ac78b574d1680284a750f347ce
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sebadob/rauthy/releases/tag/v0.38.0
---
 doc/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/ra/rauthy/package.nix   | 14 ++++++--------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e98f6d49afe7..941e3b820b26 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -17,6 +17,8 @@
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
+- `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 3e2de81ab15f..3a070233b4a7 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -9,24 +9,23 @@
   nix-update-script,
   pkg-config,
   wasm-pack,
-  wasm-bindgen-cli_0_2_129,
+  wasm-bindgen-cli_0_2_130,
   aws-lc,
   binaryen,
   lld,
-  openssl,
   rust-jemalloc-sys-unprefixed,
   sqlite,
   zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0.37.2";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PtRj5WJafeZXbYKaUL0QL6FuNL8E+Yw4Rk+efqB8r0w=";
+    hash = "sha256-dgrr5kQb7cnvn1udOb+x23Cxt87Ci9edm3hli+mkvyo=";
   };
 
   nativeBuildInputs = [
@@ -35,13 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     pkg-config
-    wasm-bindgen-cli_0_2_129
+    wasm-bindgen-cli_0_2_130
     wasm-pack
   ];
 
   buildInputs = [
     aws-lc
-    openssl
     rust-jemalloc-sys-unprefixed
     sqlite
     zstd
@@ -51,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-JXToq/nJQx7X0MzvzbNmuOYQFEFN2Ry2xQKSQwTwYWg=";
+    hash = "sha256-nPGCXSOFe0lMYBxHTKTy+3RI7Klbo//vdRVbET6QU/A=";
   };
 
-  cargoHash = "sha256-Mk5Z/X/fdsT4Wyyb83zMiT5/WXIUOcpXPwdVPB3VMt8=";
+  cargoHash = "sha256-T+VIcAlU0Udb24kr9YOmAYuouEbZkW9H5wV6D232tiA=";
 
   # Fetch the FIDO MDS blob from archive.org as it's otherwise unversioned and heavily ratelimited.
   fidoMdsBlob = fetchurl {
