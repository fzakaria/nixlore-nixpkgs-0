From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feroxbuster: 2.13.1 -> 2.14.0
Date: Fri, 13 Nov 2026 19:32:02 +0000
Message-ID: <587807.patch.db13601ea4c0@nixpkgs.nixlore.dev>
In-Reply-To: <587807@nixpkgs.nixlore.dev>
References: <587807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587807/commits/db13601ea4c09ed7bf4e6c07076a8be6a3f3a20d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/epi052/feroxbuster/releases/tag/v2.14.0
---
 pkgs/by-name/fe/feroxbuster/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feroxbuster/package.nix b/pkgs/by-name/fe/feroxbuster/package.nix
index d3d75b090568..0ebe5f9cdcdb 100644
--- a/pkgs/by-name/fe/feroxbuster/package.nix
+++ b/pkgs/by-name/fe/feroxbuster/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  aws-lc,
   fetchFromGitHub,
   openssl,
   pkg-config,
@@ -11,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "feroxbuster";
-  version = "2.13.1";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "epi052";
     repo = "feroxbuster";
     tag = "v${version}";
-    hash = "sha256-x0oNgDEuRIHDUUSAiIgcjmm6NadyBFuvz/hOcqquM3g=";
+    hash = "sha256-sDEp7Qz10FA7iGtgiDKEIljiYjGUvvI7mcCZfB2mfzw=";
   };
 
-  cargoHash = "sha256-kWRODW1BsnifEqGZj8jK5tUK/5zK1AIRSq3JSo6YmkI=";
+  cargoHash = "sha256-shR6GMpSpSGSVUIXdMWEFfBMFwPSAvJ+4O7kBcmg0KQ=";
 
   env.OPENSSL_NO_VENDOR = true;
 
@@ -29,7 +30,10 @@ rustPlatform.buildRustPackage rec {
     versionCheckHook
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   # Tests require network access
   doCheck = false;
