From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] m17n_lib: use finalAttrs
Date: Thu, 26 Nov 2026 20:31:58 +0000
Message-ID: <593824.patch.562d9d2494ad@nixpkgs.nixlore.dev>
In-Reply-To: <593824@nixpkgs.nixlore.dev>
References: <593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593824/commits/562d9d2494ad57d951e4c9c51224d1d483a7cca7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m17n_lib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/m1/m17n_lib/package.nix b/pkgs/by-name/m1/m17n_lib/package.nix
index 45297c413535..913fc0b4364a 100644
--- a/pkgs/by-name/m1/m17n_lib/package.nix
+++ b/pkgs/by-name/m1/m17n_lib/package.nix
@@ -6,12 +6,12 @@
   autoreconfHook,
   pkg-config,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "m17n-lib";
   version = "1.8.6";
 
   src = fetchurl {
-    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
+    url = "mirror://savannah/m17n/m17n-lib-${finalAttrs.version}.tar.gz";
     hash = "sha256-cSn+O3rVAPiLivhgXvB7lsh6deyYamlf/8CkCfRKfIY=";
   };
 
@@ -35,4 +35,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
