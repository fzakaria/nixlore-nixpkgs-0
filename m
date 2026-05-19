From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] mmseqs2: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:24 +0000
Message-ID: <521940.patch.adf12ceb4855@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/adf12ceb48554198ac66924c337ab14c4c320f27
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mm/mmseqs2/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
index 51680a5818d5..df21b956a5ad 100644
--- a/pkgs/by-name/mm/mmseqs2/package.nix
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -18,10 +18,11 @@
   bzip2,
   zstd,
   runCommand,
-}@args:
+}:
+
 let
   # require static library, libzstd.a
-  zstd = args.zstd.override { enableStatic = true; };
+  zstdStatic = zstd.override { enableStatic = true; };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    zstd
+    zstdStatic
   ]
   ++ lib.optionals stdenv.cc.isClang [
     llvmPackages.openmp
