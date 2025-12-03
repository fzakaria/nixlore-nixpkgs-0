From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: 0.4.3 -> 0.5.0
Date: Wed, 03 Dec 2025 19:18:53 +0000
Message-ID: <467568.patch.74eea78cf22a@nixpkgs.nixlore.dev>
In-Reply-To: <467568@nixpkgs.nixlore.dev>
References: <467568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467568/commits/74eea78cf22a5a1575fa1497c6a90eefc6a9c728
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 81b2a0bf1ecd..e5c10f0bcf8d 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -8,20 +8,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tdf";
-  version = "0.4.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "itsjunetime";
     repo = "tdf";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZC7yQt2ssbRWP7EP7QBrLe8mN9Z9Va4eLivEP/78YpM=";
+    hash = "sha256-YjIMuwQkPtwlGiQ2zs3lEZi28lfn9Z5b5zOYIDFf5qw=";
   };
 
-  cargoHash = "sha256-8JGiKlVr41YbG+mI/S0xPByKa4pwAH4cDVlznRcfCxE=";
+  cargoHash = "sha256-lGbsb3hlFen0tXBVLbm8+CE5dddv6Ner4YSAvAd3/ug=";
 
   nativeBuildInputs = [ pkg-config ];
 
+  buildFeatures = [
+    "epub"
+    "cbz"
+  ];
+
   buildInputs = [
     rustPlatform.bindgenHook
     cairo
@@ -30,9 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests depend on cpuprofiler, which is not packaged in nixpkgs
   doCheck = false;
 
-  # requires nightly features (feature(portable_simd))
-  RUSTC_BOOTSTRAP = true;
-
   meta = {
     description = "Tui-based PDF viewer";
     homepage = "https://github.com/itsjunetime/tdf";
