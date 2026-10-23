From: "asleepyskye" <skye@vixen.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rauthy: 0.36.2 -> 0.37.2
Date: Fri, 23 Oct 2026 05:50:33 +0000
Message-ID: <577676.patch.cb9dccdf46a4@nixpkgs.nixlore.dev>
In-Reply-To: <577676@nixpkgs.nixlore.dev>
References: <577676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577676/commits/cb9dccdf46a4dd1a5c87b7463bf21c2c9d3520f1
X-GitHub-Login: asleepyskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/ra/rauthy/package.nix   | 24 ++++++++++++++++++------
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cd1e79d133fb..840944271237 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -64,6 +64,8 @@
   The release also removes legacy JSONP endpoints and changes several security-sensitive operations from GET to POST with CSRF tokens.
   Review the upstream [4.6.7 release notes](https://github.com/YesWiki/yeswiki/releases/tag/v4.6.7) before upgrading custom themes or integrations.
 
+- `rauthy` has been updated to minor version 0.37. This release includes breaking changes, see the [upstream release notes](https://github.com/sebadob/rauthy/releases/tag/v0.37.0) for more details.
+
 - `zabbix.<package>` now defaults to version 7.4. If you want to keep using Zabbix 6.0, use `pkgs.zabbix60.<package>`.
   Note that Zabbix 6.0 is in limited support, and will be deprecated on February 28, 2027. Consider upgrading.
 
diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 59bede3f8a0f..8eb334c4b9bd 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchurl,
   fetchFromGitHub,
   fetchNpmDeps,
   rustPlatform,
@@ -8,20 +9,20 @@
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
-  version = "0.36.2";
+  version = "0.37.2";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+7fCkG1omdFgbmZDYGPiQTWCvcHtui+Fv0dXXzuJ08=";
+    hash = "sha256-PtRj5WJafeZXbYKaUL0QL6FuNL8E+Yw4Rk+efqB8r0w=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     perl
-    wasm-bindgen-cli_0_2_126
+    wasm-bindgen-cli_0_2_129
     wasm-pack
   ];
 
@@ -40,10 +41,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-mDJMETAasMXIH9yCh2zfeaPNQUaYlHjxz8jDf7LySaY=";
+    hash = "sha256-JXToq/nJQx7X0MzvzbNmuOYQFEFN2Ry2xQKSQwTwYWg=";
   };
 
-  cargoHash = "sha256-VPavc79U8AFhctktJ2Z2M75zguTGz7fhJGtMPXLqIgQ=";
+  cargoHash = "sha256-Mk5Z/X/fdsT4Wyyb83zMiT5/WXIUOcpXPwdVPB3VMt8=";
+
+  # Fetch the FIDO MDS blob from archive.org as it's otherwise unversioned and heavily ratelimited.
+  fidoMdsBlob = fetchurl {
+    url = "https://web.archive.org/web/20260907230546/https://mds.fidoalliance.org/";
+    hash = "sha256-3bbeK2LzurqZC9MS0JHKUzueoZ2u+MXTyt+1SGCQCn4=";
+  };
 
   preBuild = ''
     pushd src/wasm-modules
@@ -53,6 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pushd "$npmRoot"
     npm run build
     popd
+    # This is embedded in the release binary, so we build it from the fetched blob.
+    # Tool built with the debug profile to match upstream.
+    cargo run --offline --locked --jobs "$NIX_BUILD_CORES" --profile dev --bin fido-mds-prep -- \
+        --source ${finalAttrs.fidoMdsBlob} --out assets/fido_mds/dataset.bin
   '';
 
   # Tests fail and appear unmaintained upstream.
@@ -71,6 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       angelodlfrtr
       ungeskriptet
+      asleepyskye
     ];
   };
 })
