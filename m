From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linphonePackages.bctoolbox: swap `openssl` for `bc-mbedtls`
Date: Wed, 15 Oct 2025 18:57:50 +0000
Message-ID: <452342.patch.440b7ec708c8@nixpkgs.nixlore.dev>
In-Reply-To: <452342@nixpkgs.nixlore.dev>
References: <452342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452342/commits/440b7ec708c84214559a807d49a4c3105eae72da
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/bctoolbox/default.nix    | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
index 55830150633f..c9e47a388d10 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
@@ -2,7 +2,7 @@
   bcunit,
   bc-decaf,
   mkLinphoneDerivation,
-  openssl,
+  bc-mbedtls,
   lib,
 
   # tests
@@ -14,15 +14,14 @@ mkLinphoneDerivation (finalAttrs: {
   propagatedBuildInputs = [
     bcunit
     bc-decaf
-    openssl
+    bc-mbedtls
   ];
 
   cmakeFlags = [
     "-DENABLE_STRICT=NO"
 
-    # mbedtils does not build
-    "-DENABLE_MBEDTLS=NO"
-    "-DENABLE_OPENSSL=YES"
+    "-DENABLE_MBEDTLS=YES"
+    "-DENABLE_OPENSSL=NO"
   ];
 
   strictDeps = true;
