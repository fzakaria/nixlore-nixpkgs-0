From: "Aaqa Ishtyaq" <aaqaishtyaq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iay: 0.4.3 -> 0.5.0
Date: Tue, 28 Jul 2026 15:10:49 +0000
Message-ID: <546723.patch.bce7659126b6@nixpkgs.nixlore.dev>
In-Reply-To: <546723@nixpkgs.nixlore.dev>
References: <546723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546723/commits/bce7659126b686ff2ba1f25b35334bd300f3d219
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add gitMinimal to nativeCheckInputs for the new VCS regression tests.
---
 pkgs/by-name/ia/iay/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ia/iay/package.nix b/pkgs/by-name/ia/iay/package.nix
index 0037751d804a..2d88bcd11621 100644
--- a/pkgs/by-name/ia/iay/package.nix
+++ b/pkgs/by-name/ia/iay/package.nix
@@ -5,20 +5,21 @@
   rustPlatform,
   openssl,
   pkg-config,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iay";
-  version = "0.4.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "aaqaishtyaq";
     repo = "iay";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-oNUK2ROcocKoIlAuNZcJczDYtSchzpB1qaYbSYsjN50=";
+    hash = "sha256-H0h3ChS+B8+Pnet8rNQIkpr4k/t7P2hYrS06dademUU=";
   };
 
-  cargoHash = "sha256-QO9gzJKSBMs5s1fCfpBuyHDK9uE1B148bMjp8RjH4nY=";
+  cargoHash = "sha256-66bhmIk/YCweL9GquPpObkkl2Sn45IlU2HqnKn43294=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -26,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  nativeCheckInputs = [ gitMinimal ];
+
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_LDFLAGS = toString [
       "-framework"
