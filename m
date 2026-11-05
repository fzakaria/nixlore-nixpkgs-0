From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mesh-llm: leave skippy-package-builder's tests to skippy-tools
Date: Thu, 05 Nov 2026 10:37:11 +0000
Message-ID: <583562.patch.bc185a30bbc3@nixpkgs.nixlore.dev>
In-Reply-To: <583562@nixpkgs.nixlore.dev>
References: <583562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583562/commits/bc185a30bbc372c93ed4ae01d6da5a1646353ece
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index cc1015f4cf75..4bfafeee73bd 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -106,14 +106,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # https://github.com/Mesh-LLM/mesh-llm/issues/2740).
     "--exclude"
     "xtask"
+    # Never loads the runtime, so it only works linked against llama.cpp. As in
+    # upstream's just/ci.just, it's tested on its own build: skippy-tools.
+    "--exclude"
+    "skippy-package-builder"
   ];
   checkFlags = [
-    # Runs the skippy-package-builder binary, which never loads the runtime:
-    # upstream builds and tests it statically, but the workspace-wide test run
-    # gives it the dynamic one
-    # (https://github.com/Mesh-LLM/mesh-llm/issues/2740). This package doesn't
-    # install it.
-    "--skip=inspect_local_gguf_does_not_prepare_download_caches"
     # Expects a cancellation after 50 ms to land before a 200 ms deadline,
     # which a loaded builder misses.
     "--skip=deadline_cancellation_and_normal_exit_clean_only_owned_tree"
@@ -176,7 +174,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # curl and python3 run the QA harnesses in scripts/, and runner-cleanup's
   # tests create git worktrees. The analytics tests need a CA bundle: their
   # HTTP client can't be built without roots
-  # (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
+  # (https://github.com/Mesh-LLM/mesh-llm/pull/3138).
   nativeCheckInputs = [
     cacert
     curl
