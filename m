From: "Dallin Hogenson" <dallin.hogenson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obscura: 0.2.2 -> 0.2.5
Date: Thu, 22 Oct 2026 00:58:30 +0000
Message-ID: <577144.patch.20947c4c12f4@nixpkgs.nixlore.dev>
In-Reply-To: <577144@nixpkgs.nixlore.dev>
References: <577144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577144/commits/20947c4c12f40632d1b5bf4c428711123e75d11e
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use simdutf-enabled rusty_v8 archives to match the feature enabled by deno_core and avoid undefined simdutf symbols at link time. Update the updater to preserve this archive selection.
---
 pkgs/by-name/ob/obscura/librusty_v8.nix | 10 +++++-----
 pkgs/by-name/ob/obscura/package.nix     |  8 ++++----
 pkgs/by-name/ob/obscura/update.sh       | 10 ++++++----
 3 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ob/obscura/librusty_v8.nix b/pkgs/by-name/ob/obscura/librusty_v8.nix
index 921d47b68afe..ca019d70c6ee 100644
--- a/pkgs/by-name/ob/obscura/librusty_v8.nix
+++ b/pkgs/by-name/ob/obscura/librusty_v8.nix
@@ -5,18 +5,18 @@
 }:
 
 let
-  version = "137.3.0";
+  version = "150.4.0";
   hashes = {
-    x86_64-linux = "0rv5nl4gcbvdpk3mdwbqvw180nfx2wk173q1cqrvv2h1agg1ys52";
-    aarch64-linux = "14kci8zl7i5cjrbf2jyky5i9gpa4bsjw8khfk4xc8yf1875x0s73";
-    aarch64-darwin = "0w70ykqip4a84z3cb5vibdqw91lywwahl9pc05mw8lp54ikksl30";
+    x86_64-linux = "0xml6268gjs2pj7xf50gx3ly337c63j5l724b9hgrwfi235651zl";
+    aarch64-linux = "09x5ck4fh3i90dfx1apambmmif0pwm18p19jdxwsb5m32lw2i7jk";
+    aarch64-darwin = "1343g7vh3wa3vjaafif6v5gnb6chn7aq7bvh3nn7j6qcba6zvvss";
   };
 in
 stdenv.mkDerivation {
   name = "librusty_v8-${version}";
 
   src = fetchurl {
-    url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/librusty_v8_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
     sha256 =
       hashes.${stdenv.hostPlatform.system}
         or (throw "librusty_v8: unsupported platform ${stdenv.hostPlatform.system}");
diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
index cd9aaaa74036..d017ea65a091 100644
--- a/pkgs/by-name/ob/obscura/package.nix
+++ b/pkgs/by-name/ob/obscura/package.nix
@@ -19,16 +19,16 @@ in
 rustPlatform.buildRustPackage rec {
   pname = "obscura";
   __structuredAttrs = true;
-  version = "0.2.2";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "h4ckf0r0day";
     repo = "obscura";
     rev = "v${version}";
-    hash = "sha256-ponNfeiRO4ajUYRZ3Pz3JYtPW1j8OP5jGDSF/a6PYuw=";
+    hash = "sha256-92Y4sjlH9K8PBjpLaCq84y9tu8fcEDzIDFRBDjEU2a0=";
   };
 
-  cargoHash = "sha256-YUKy5m6gOHD62kcOuk/o3oj1MfudeetBQV4q5asaOqQ=";
+  cargoHash = "sha256-kQ4RmRigvaHZ5D+QRlj/lNi9V2NXwjF6zezwlHSdB14=";
 
   # Enable the `render` (HTML rendering/PDF) and `stealth` (anti-bot
   # evasion) features.
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_NO_VENDOR = 1;
     RUSTY_V8_ARCHIVE = librusty_v8;
     # Upstream never bumps the workspace Cargo.toml version per release (still
-    # 0.1.0 at the v0.2.2 tag); obscura-cli/build.rs only reports the git tag
+    # 0.1.0 at the v0.2.5 tag); obscura-cli/build.rs only reports the git tag
     # on GitHub Actions and otherwise falls back to CARGO_PKG_VERSION. Pin it
     # here so `obscura --version` matches the packaged release.
     OBSCURA_VERSION = version;
diff --git a/pkgs/by-name/ob/obscura/update.sh b/pkgs/by-name/ob/obscura/update.sh
index 5b7ff405b341..a3b679336c3f 100755
--- a/pkgs/by-name/ob/obscura/update.sh
+++ b/pkgs/by-name/ob/obscura/update.sh
@@ -23,6 +23,8 @@ if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
   exit 0
 fi
 
+# deno_core enables rusty_v8's simdutf feature. RUSTY_V8_ARCHIVE bypasses
+# rusty_v8's feature-based archive selection, so select the matching build here.
 TEMP_FILE=$(mktemp)
 cat >"$TEMP_FILE" <<EOF
 {
@@ -34,16 +36,16 @@ cat >"$TEMP_FILE" <<EOF
 let
   version = "$NEW_VERSION";
   hashes = {
-    x86_64-linux = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz")";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz")";
-    aarch64-darwin = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_release_aarch64-apple-darwin.a.gz")";
+    x86_64-linux = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_simdutf_release_x86_64-unknown-linux-gnu.a.gz")";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_simdutf_release_aarch64-unknown-linux-gnu.a.gz")";
+    aarch64-darwin = "$(nix-prefetch-url --type sha256 "https://github.com/denoland/rusty_v8/releases/download/v${NEW_VERSION}/librusty_v8_simdutf_release_aarch64-apple-darwin.a.gz")";
   };
 in
 stdenv.mkDerivation {
   name = "librusty_v8-\${version}";
 
   src = fetchurl {
-    url = "https://github.com/denoland/rusty_v8/releases/download/v\${version}/librusty_v8_release_\${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v\${version}/librusty_v8_simdutf_release_\${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
     sha256 =
       hashes.\${stdenv.hostPlatform.system}
         or (throw "librusty_v8: unsupported platform \${stdenv.hostPlatform.system}");
