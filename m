From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmat-oss: fix build on darwin
Date: Sun, 16 Nov 2025 16:35:40 +0000
Message-ID: <462294.patch.aad03c322d61@nixpkgs.nixlore.dev>
In-Reply-To: <462294@nixpkgs.nixlore.dev>
References: <462294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462294/commits/aad03c322d615d3125e7b9f029b9686b16e18308
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmat-oss/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
index 569ec114d158..aaa363a6c8d6 100644
--- a/pkgs/by-name/hm/hmat-oss/package.nix
+++ b/pkgs/by-name/hm/hmat-oss/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
 
+  # Accelerate marks old CBLAS symbols deprecated, triggering -Werror.
+  #   error: 'cblas_saxpy' is deprecated: first deprecated in macOS 13.3 - An updated CBLAS interface supporting ILP64 is available.  Please compile with -DACCELERATE_NEW_LAPACK to access the new headers and -DACCELERATE_LAPACK_ILP64 for ILP64 support. [-Werror,-Wdeprecated-declarations]
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=deprecated-declarations";
+
   enableParallelBuilding = true;
 
   meta = {
