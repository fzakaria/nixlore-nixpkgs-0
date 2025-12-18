From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xsimd: always apply all patches
Date: Thu, 18 Dec 2025 17:17:24 +0000
Message-ID: <472110.patch.d10230a80703@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110/commits/d10230a807037f39b530b80f6c49bec55b6cca50
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsimd/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsimd/package.nix b/pkgs/by-name/xs/xsimd/package.nix
index 0a3cabfc2969..8167578282e9 100644
--- a/pkgs/by-name/xs/xsimd/package.nix
+++ b/pkgs/by-name/xs/xsimd/package.nix
@@ -17,8 +17,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-L4ttJxP46uNwQAEUMoJ8rsc51Le2GeIGbT1kX7ZzcPA=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # https://github.com/xtensor-stack/xsimd/issues/1030
+  patches = [
+    # See: https://github.com/xtensor-stack/xsimd/issues/1030
+    #
+    # NOTE: Although the patch is needed only on Darwin, it is safer to always
+    # include it, to avoid a situation an linux user trying to update the
+    # package fails to notice it doesn't apply on their platform. We prefer not
+    # performing this test on linux platforms too although it should pass.
     ./disable-test_error_gamma.patch
 
     # https://github.com/xtensor-stack/xsimd/issues/1063
