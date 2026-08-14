From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec-ffi: reduce library size
Date: Fri, 14 Aug 2026 18:55:31 +0000
Message-ID: <552734.patch.08d0957397f3@nixpkgs.nixlore.dev>
In-Reply-To: <552734@nixpkgs.nixlore.dev>
References: <552734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552734/commits/08d0957397f35b4a4831001381839d7c0f76d288
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretspec-ffi/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretspec-ffi/package.nix b/pkgs/by-name/se/secretspec-ffi/package.nix
index 0957ecafb696..6ba1be090952 100644
--- a/pkgs/by-name/se/secretspec-ffi/package.nix
+++ b/pkgs/by-name/se/secretspec-ffi/package.nix
@@ -27,10 +27,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ cargo-c ];
 
+  # Keep the static archive intact while removing non-exported symbols from the shared library.
+  stripDebugFlags = if stdenv.hostPlatform.isDarwin then [ "-x" ] else [ "--strip-unneeded" ];
+  stripExclude = [ "lib/libsecretspec_ffi.a" ];
+
   buildPhase = ''
     runHook preBuild
     ${buildPackages.rust.envVars.setEnv} cargo cbuild -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --release --frozen --prefix=${placeholder "out"} \
+      --profile dist --frozen --prefix=${placeholder "out"} \
       --target ${stdenv.hostPlatform.rust.rustcTarget}
     runHook postBuild
   '';
@@ -38,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
     ${buildPackages.rust.envVars.setEnv} cargo cinstall -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --release --frozen --prefix=${placeholder "out"} \
+      --profile dist --frozen --prefix=${placeholder "out"} \
       --target ${stdenv.hostPlatform.rust.rustcTarget}
     runHook postInstall
   '';
@@ -46,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkPhase = ''
     runHook preCheck
     ${buildPackages.rust.envVars.setEnv} cargo ctest -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --release --frozen --prefix=${placeholder "out"} \
+      --profile dist --frozen --prefix=${placeholder "out"} \
       --target ${stdenv.hostPlatform.rust.rustcTarget}
     runHook postCheck
   '';
