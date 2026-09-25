From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] codex: stamp builds with release commit
Date: Fri, 25 Sep 2026 18:52:45 +0000
Message-ID: <566925.patch.73d04a3d8630@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925/commits/73d04a3d8630d6daca8bc603256fe2c79a0c8c7d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The voice helper accepts only clients carrying the same build
identity. Codex doctor also reports the revision as build
provenance. Resolve each release tag to its commit and pass that
revision to both upstream stamping interfaces.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/co/codex/package.nix            |  8 +++++++-
 pkgs/by-name/co/codex/update-build-commit.sh | 18 ++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/co/codex/update-build-commit.sh

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 37c7ea40cc76..5fb12488221a 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -34,10 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
-    tag = "rust-v${finalAttrs.version}";
+    rev = finalAttrs.buildCommit;
     hash = "sha256-vYVQoXQdaK0bejUzcpf9uVrzNWWWAct9AsO/t261FAs=";
   };
 
+  # Matching client/helper stamps; build_id() requires a full commit SHA.
+  buildCommit = "092d3acd6bec3e3a14bdc7e7a2810ab628ab759d";
+
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
   cargoHash = "sha256-UTu+ws1DqL375C+1jaVI9HBqDHnTuAQr7/h1rSzsEzg=";
@@ -94,6 +97,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # stringop-overflow in BoringSSL's a_bitstr.cc) while keeping Clang's
   # character-conversion warning-as-error disabled.
   env = {
+    CODEX_BUILD_COMMIT = finalAttrs.buildCommit;
     LIBCLANG_PATH = "${lib.getLib libclang}/lib";
     NIX_CFLAGS_COMPILE = toString (
       lib.optionals stdenv.cc.isGNU [
@@ -105,6 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     );
     RUSTY_V8_ARCHIVE = librusty_v8;
     RUSTY_V8_SRC_BINDING_PATH = librusty_v8_src_binding;
+    STABLE_GIT_COMMIT = finalAttrs.buildCommit;
   }
   // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # Link with lld on Darwin. nixpkgs' classic open-source ld64 fails to insert
@@ -137,6 +142,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
+    ./update-build-commit.sh
     (nix-update-script {
       extraArgs = [
         "--use-github-releases"
diff --git a/pkgs/by-name/co/codex/update-build-commit.sh b/pkgs/by-name/co/codex/update-build-commit.sh
new file mode 100755
index 000000000000..1962e9df2b7c
--- /dev/null
+++ b/pkgs/by-name/co/codex/update-build-commit.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+package_dir=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+package_file="$package_dir/package.nix"
+release=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
+  "https://api.github.com/repos/openai/codex/releases/latest")
+tag=$(jq --exit-status --raw-output '.tag_name' <<<"$release")
+commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
+  "https://api.github.com/repos/openai/codex/commits/$tag" \
+  | jq --exit-status --raw-output '.sha')
+
+sed --in-place --regexp-extended \
+  "s|buildCommit = \"[0-9a-f]{40}\";|buildCommit = \"$commit\";|" \
+  "$package_file"
