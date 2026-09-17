From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yffi: use cargo-c to generate pc file
Date: Thu, 17 Sep 2026 10:14:25 +0000
Message-ID: <564162.patch.b907bbec4313@nixpkgs.nixlore.dev>
In-Reply-To: <564162@nixpkgs.nixlore.dev>
References: <564162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564162/commits/b907bbec4313984f4d9ffaf68fb6a9ab62021558
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yf/yffi/package.nix | 44 ++++++++++++++++++++++++++------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
index b037a0ebd53b..abc1d4ca3c03 100644
--- a/pkgs/by-name/yf/yffi/package.nix
+++ b/pkgs/by-name/yf/yffi/package.nix
@@ -1,7 +1,8 @@
 {
   fetchFromGitHub,
   lib,
-  rust-cbindgen,
+  buildPackages,
+  cargo-c,
   rustPlatform,
   stdenv,
 }:
@@ -21,12 +22,43 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "yffi";
 
+  postPatch = ''
+    cat << 'EOF' >> yffi/Cargo.toml
+    [features]
+    capi = []
+
+    [package.metadata.capi.header]
+    name = "libyrs"
+    subdirectory = false
+    EOF
+  '';
+
   nativeBuildInputs = [
-    rust-cbindgen
+    cargo-c
   ];
 
-  postBuild = ''
-    cbindgen --config yffi/cbindgen.toml --crate yffi --output libyrs.h --lang C
+  buildPhase = ''
+    runHook preBuild
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p yffi -j $NIX_BUILD_CORES \
+      --frozen --release --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall -p yffi -j $NIX_BUILD_CORES \
+      --frozen --release --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    ${buildPackages.rust.envVars.setEnv} cargo ctest -p yffi -j $NIX_BUILD_CORES \
+      --frozen --release --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postCheck
   '';
 
   postCheck = ''
@@ -34,10 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./yrs-ffi-tests
   '';
 
-  postInstall = ''
-    install -Dm644 libyrs.h $out/include/libyrs.h
-  '';
-
   meta = {
     description = "C foreign function interface for Yrs";
     homepage = "https://github.com/y-crdt/y-crdt/tree/main/yffi";
