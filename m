From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moshi: use system oniguruma
Date: Mon, 04 May 2026 06:48:48 +0000
Message-ID: <516352.patch.42c128c83a5b@nixpkgs.nixlore.dev>
In-Reply-To: <516352@nixpkgs.nixlore.dev>
References: <516352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516352/commits/42c128c83a5b29cffaea0c3f62fe44bace2c698a
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moshi/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
index 90adc5a25dbd..9b4b90df7da5 100644
--- a/pkgs/by-name/mo/moshi/package.nix
+++ b/pkgs/by-name/mo/moshi/package.nix
@@ -12,6 +12,7 @@
 
   # buildInputs
   libopus,
+  oniguruma,
   openssl,
   sentencepiece,
   alsa-lib,
@@ -74,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libopus
+    oniguruma
     openssl
     sentencepiece
   ]
@@ -92,7 +94,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     lib.optionals stdenv.hostPlatform.isDarwin [ "metal" ]
     ++ lib.optionals config.cudaSupport [ "cuda" ];
 
-  env = lib.optionalAttrs config.cudaSupport {
+  env = {
+    # use system oniguruma
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  }
+  // lib.optionalAttrs config.cudaSupport {
     CUDA_COMPUTE_CAP = cudaCapability';
 
     # We already list CUDA dependencies in buildInputs
