From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] suitesparse: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:22 +0000
Message-ID: <521940.patch.a34744429512@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/a34744429512eed385d6d193ef832d1312bd7eba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/su/suitesparse/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index 4cb0c4260e6c..3ebdfd9b4b69 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -13,11 +13,10 @@
   enableCuda ? config.cudaSupport,
   cudaPackages,
   llvmPackages,
-}@inputs:
+}:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else stdenv;
 in
 effectiveStdenv.mkDerivation rec {
   pname = "suitesparse";
