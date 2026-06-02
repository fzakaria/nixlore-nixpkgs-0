From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] azimuth: fix build
Date: Tue, 02 Jun 2026 18:17:08 +0000
Message-ID: <527242.patch.ede3b8ea8056@nixpkgs.nixlore.dev>
In-Reply-To: <527242@nixpkgs.nixlore.dev>
References: <527242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527242/commits/ede3b8ea8056c0a7a75a5faf173fceb2508dc8d6
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azimuth/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
index 4215dc7b9993..56213ef7696d 100644
--- a/pkgs/by-name/az/azimuth/package.nix
+++ b/pkgs/by-name/az/azimuth/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     makeBinaryWrapper
     which
+    SDL2
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     icnsify
@@ -47,11 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs src/azimuth/system/generate_blob_index.sh
 
-    # Modern Clang over-erroring measures
+    # Remove over-erroring measures
     substituteInPlace Makefile \
-      --replace-fail \
-        '-Werror' \
-        '-Werror -Wno-uninitialized-const-pointer -Wno-default-const-init-var-unsafe'
+      --replace-fail "-Werror" ""
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # iconutil is not available in the build sandbox
