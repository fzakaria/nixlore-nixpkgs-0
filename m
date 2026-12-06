From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meilisearch: set version control metadata in build
Date: Sun, 06 Dec 2026 01:06:07 +0000
Message-ID: <598155.patch.4dabb5cdc70c@nixpkgs.nixlore.dev>
In-Reply-To: <598155@nixpkgs.nixlore.dev>
References: <598155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598155/commits/4dabb5cdc70cd89b77178c433a9ae7eb4fb07d95
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meilisearch expects to have Git metadata to embed in the build binaries,
but this isn't included in the Nixpkgs builds since we normally delete
.git directories.  Make this metadata available by storing it when
cloning the source, then providing the values in environment variables
during the build.

Resolves #484141.
---
 pkgs/by-name/me/meilisearch/package.nix | 29 ++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 3c77df428580..bfcd30472e74 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -19,7 +19,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "meilisearch";
     repo = "meilisearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DyAXO5QHF/BqhOsKj6K4mh5gpSGvaa32UIi79x+jYSI=";
+
+    # Store Git commit information used by the build script that won't be
+    # available once the .git directory is deleted.
+    forceFetchGit = true;
+    postCheckout = ''
+      (
+          cd "$out"
+          hash="$(git rev-parse HEAD)"
+          message="$(git log -1 --pretty=format:%B)"
+          timestamp="$(git log -1 --pretty=format:%cI)"
+          describe="$(git describe --always --tags)"
+          printf 'declare -x %s=%q\n' \
+                  VERGEN_GIT_SHA "$hash" \
+                  VERGEN_GIT_COMMIT_MESSAGE "$message" \
+                  VERGEN_GIT_COMMIT_TIMESTAMP "$timestamp" \
+                  VERGEN_GIT_DESCRIBE "$describe" |
+              tee build-env
+      )
+    '';
+
+    hash = "sha256-CO3qdkYIhgmLkEz23i+Teh9kixCT3IJZHgNLsgX0Wj4=";
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
@@ -39,6 +59,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys-unprefixed
   ];
 
+  # Pick up environment variables stored when fetching the git package, then
+  # delete the file for a clean build environment.
+  preBuild = ''
+    source build-env
+    rm build-env
+  '';
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
     tests = {
