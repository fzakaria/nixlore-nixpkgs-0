From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] aws-c-http: 0.10.4 -> 0.10.11
Date: Mon, 16 Mar 2026 21:13:11 +0000
Message-ID: <500516.patch.d231548e88a9@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516/commits/d231548e88a91b52e897a706f07675b4ba3c60d0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-http/compare/v0.10.4...v0.10.11
---
 pkgs/by-name/aw/aws-c-http/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-http/package.nix b/pkgs/by-name/aw/aws-c-http/package.nix
index 01b333b01b35..7756e6a91060 100644
--- a/pkgs/by-name/aw/aws-c-http/package.nix
+++ b/pkgs/by-name/aw/aws-c-http/package.nix
@@ -14,13 +14,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-http";
   # nixpkgs-update: no auto update
-  version = "0.10.4";
+  version = "0.10.11";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-http";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t9PoxOjgV9qLris+C18SaEwXodBGcgK591LZl0dajxU=";
+    hash = "sha256-wkVhO4iLt9BEZSPW1NuGFDZWPOT4GPqemCG3p17gklM=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # http.c:571:12: error: implicit declaration of function 'aws_io_error_code_is_retryable' [-Wimplicit-function-declaration]
+    "-Wno-error=implicit-function-declaration"
+  ];
+
+  # Tests require network access.
+  doCheck = false;
+
   passthru.tests = {
     inherit nix;
   };
@@ -46,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C99 implementation of the HTTP/1.1 and HTTP/2 specifications";
     homepage = "https://github.com/awslabs/aws-c-http";
+    changelog = "https://github.com/awslabs/aws-c-http/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ r-burns ];
