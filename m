From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] rauthy: prepare 0.37.1 release qualification
Date: Sat, 12 Sep 2026 12:36:44 +0000
Message-ID: <562580.patch.83212789d995@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/83212789d99580ca3b1adf75d3349f9f769fda79
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the password-reset snapshot with the released version containing that fix and current security fixes. Match wasm-bindgen 0.2.129 from the release Cargo.lock and remove the serialization workaround now fixed upstream. Fixed-output hashes are intentionally unset during the draft hosted hash-preparation pass; this revision is not merge-ready.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 pkgs/by-name/ra/rauthy/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 7da425e6e224..548b2ef31be5 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -8,20 +8,20 @@
   nix-update-script,
   perl,
   wasm-pack,
-  wasm-bindgen-cli_0_2_126,
+  wasm-bindgen-cli_0_2_129,
   binaryen,
   lld,
   rust-jemalloc-sys-unprefixed,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0-unstable-2026-09-14";
+  version = "0.37.1";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
-    rev = "5c3e2bb4f1735fd684d804eff03c98c9ef23f16e";
-    hash = "sha256-RKO4KHuzKq1k+jRL6Pl5RWMVkYx7QCstTSL7YIfnsC8=";
+    rev = "v${finalAttrs.version}";
+    hash = lib.fakeHash;
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     perl
-    wasm-bindgen-cli_0_2_126
+    wasm-bindgen-cli_0_2_129
     wasm-pack
   ];
 
@@ -40,19 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-VdOJOine6UQ/muVANoOiw5F3ECQ1OXPXqCuCoA3sLEA=";
+    hash = lib.fakeHash;
   };
 
-  cargoHash = "sha256-MqLGaP+4H7UP6vuoexAnTrkxo8345lckWI6wwluwZN4=";
-
-  postPatch = ''
-        substituteInPlace src/api_types/src/users.rs \
-          --replace-fail \
-            '#[cfg_attr(debug_assertions, derive(Serialize))]
-    #[serde(rename_all = "lowercase")]' \
-            '#[derive(Serialize)]
-    #[serde(rename_all = "lowercase")]'
-  '';
+  cargoHash = lib.fakeHash;
 
   preBuild = ''
     pushd src/wasm-modules
