From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brioche: 0.1.7 -> 0.1.8
Date: Thu, 19 Nov 2026 11:15:07 +0000
Message-ID: <590388.patch.a6f8132d67dc@nixpkgs.nixlore.dev>
In-Reply-To: <590388@nixpkgs.nixlore.dev>
References: <590388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590388/commits/a6f8132d67dcc2006454db2850f6d18a22e84585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brioche-dev/brioche/compare/v0.1.7...v0.1.8

Changelog: https://github.com/brioche-dev/brioche/blob/v0.1.8/CHANGELOG.md
---
 pkgs/by-name/br/brioche/fetchers.nix       |  3 ++-
 pkgs/by-name/br/brioche/librusty_v8.nix    |  8 ++++----
 pkgs/by-name/br/brioche/package.nix        | 10 ++++++----
 pkgs/by-name/br/brioche/update-librusty.sh |  6 +++---
 4 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/br/brioche/fetchers.nix b/pkgs/by-name/br/brioche/fetchers.nix
index 41b800a6e63c..48b0cae8dc66 100644
--- a/pkgs/by-name/br/brioche/fetchers.nix
+++ b/pkgs/by-name/br/brioche/fetchers.nix
@@ -10,7 +10,8 @@
     args:
     fetchurl {
       name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      # deno_core enables the `simdutf` feature of the v8 crate
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
       sha256 = args.shas.${stdenv.hostPlatform.system};
       meta = {
         inherit (args) version;
diff --git a/pkgs/by-name/br/brioche/librusty_v8.nix b/pkgs/by-name/br/brioche/librusty_v8.nix
index a15d2d5b2e14..d32785aef096 100644
--- a/pkgs/by-name/br/brioche/librusty_v8.nix
+++ b/pkgs/by-name/br/brioche/librusty_v8.nix
@@ -2,11 +2,11 @@
 { fetchLibrustyV8 }:
 
 fetchLibrustyV8 {
-  version = "146.9.0";
+  version = "149.0.0";
   shas = {
     # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "167yh6wabn154axrylam4p76n5a411rqjdgaza4dwsfc5cg2zvv2";
-    aarch64-linux = "1lmpqndmv9lyzsca1sx4prw76fsnk63cr1i15jdmk764j3zyyki6";
-    aarch64-darwin = "0hm2wdkd5palsxdw0r9y5365gdww7f37g5z9260sa639211lipp4";
+    x86_64-linux = "0v9gssffcf99xs916jfyq2jyjgiqqnqrhk2swnm1f7vmzq11i6m6";
+    aarch64-linux = "1sfwy2czgdvkfk3r1a6acdw2kv4l2xalanvwzg02x19w9y0wvi7h";
+    aarch64-darwin = "1phxc4ddnzypzcqvy7d2h5bi9z828rkqpy43kv0yzcn5if131277";
   };
 }
diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
index 6e208f8ddb57..66f6badd2376 100644
--- a/pkgs/by-name/br/brioche/package.nix
+++ b/pkgs/by-name/br/brioche/package.nix
@@ -19,16 +19,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brioche";
-  version = "0.1.7";
+  version = "0.1.8";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "brioche-dev";
     repo = "brioche";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j0Hi75olubvlHEOzVbW0cMAslZFWCzHiwXaBqmkXzmE=";
+    hash = "sha256-xxuw+gU8xP5Nl+PHJa220xwfOrenh2gC/F7v2X5QG5U=";
   };
 
-  cargoHash = "sha256-3UvggE45Gvus5ghd64ZK+Nh/VB3NJBmZNrbStl/xJu0=";
+  cargoHash = "sha256-jgvLg+43Kkhb1ZVtXB2GN9INgXeKzWWjrGax+dqAC/g=";
 
   env = {
     OPENSSL_NO_VENDOR = true;
@@ -63,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Package manager for building and running complex software projects";
     homepage = "https://brioche.dev/";
     downloadPage = "https://github.com/brioche-dev/brioche";
-    changelog = "https://github.com/brioche-dev/brioche/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/brioche-dev/brioche/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "brioche";
diff --git a/pkgs/by-name/br/brioche/update-librusty.sh b/pkgs/by-name/br/brioche/update-librusty.sh
index 575755a3c110..53cc431ab41f 100755
--- a/pkgs/by-name/br/brioche/update-librusty.sh
+++ b/pkgs/by-name/br/brioche/update-librusty.sh
@@ -34,9 +34,9 @@ fetchLibrustyV8 {
   version = "$NEW_VERSION";
   shas = {
     # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
-    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-apple-darwin.a.gz)";
+    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_simdutf_release_x86_64-unknown-linux-gnu.a.gz)";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_simdutf_release_aarch64-unknown-linux-gnu.a.gz)";
+    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_simdutf_release_aarch64-apple-darwin.a.gz)";
   };
 }
 EOF
