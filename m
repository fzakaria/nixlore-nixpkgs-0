From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] deno: remove esbuild use in tests
Date: Mon, 22 Sep 2025 14:18:00 +0000
Message-ID: <445232.patch.adabc8e1f69f@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232/commits/adabc8e1f69f9accc7a0d36333a8aa12e4fb6b51
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of esbuild needs to exactly match the version deno requires
for currently one integration test.
https://github.com/evanw/esbuild/blob/195e05c16f03a341390feef38b8ebf17d3075e14/cmd/esbuild/main.go#L206-L214

Updating esbuild in lockstep with deno releases isn't ideal and neither is
modifying the deno source and diverging from upstream.
A placeholder must be provided or the code which mocks an npm registry
will fail for over 260 tests which use it.
---
 pkgs/by-name/de/deno/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 73eebbd47a28..e3375e595437 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -21,7 +21,6 @@
   nodejs,
   git,
   python3,
-  esbuild,
 }:
 
 let
@@ -99,9 +98,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     || (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isx86_64));
 
   preCheck =
-    # Provide esbuild binary at `./third_party/prebuilt/` just like upstream:
-    # https://github.com/denoland/deno_third_party/tree/master/prebuilt
-    # https://github.com/denoland/deno/blob/main/tests/util/server/src/servers/npm_registry.rs#L402
+    # Provide placeholder file for esbuild.
+    # The version of esbuild needs to exactly match the version deno requires
+    # for currently one integration test.
+    # https://github.com/evanw/esbuild/blob/195e05c16f03a341390feef38b8ebf17d3075e14/cmd/esbuild/main.go#L206-L214
+    # Updating esbuild in lockstep with deno releases isn't ideal and neither is
+    # modifying the deno source and diverging from upstream.
+    # A placeholder must be provided or the code which mocks an npm registry
+    # will fail for over 260 tests which use it.
     let
       platform =
         if stdenv.hostPlatform.isLinux then
@@ -120,7 +124,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     ''
       mkdir -p ./third_party/prebuilt/${platform}
-      cp ${lib.getExe esbuild} ./third_party/prebuilt/${platform}/esbuild-${arch}
+      touch ./third_party/prebuilt/${platform}/esbuild-${arch}
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Unset the env var defined by bintools-wrapper because it triggers Deno's sandbox protection in some tests.
@@ -169,6 +173,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Use of VSOCK, might not be available on all platforms
     "--skip=js_unit_tests::serve_test"
     "--skip=js_unit_tests::fetch_test"
+
+    # Requires a specific release of esbuild.
+    "--skip=watcher::bundle_watch"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Expects specific shared libraries from macOS to be linked
