From: "icyrockcom" <icyrock.com@icyrock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] fuse-archive: 1.10 -> 1.22
Date: Sun, 31 May 2026 19:16:44 +0000
Message-ID: <526464.patch.dd027618a098@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/dd027618a098074eca00171c6669c1bfe53bbbef
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-archive/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-archive/package.nix b/pkgs/by-name/fu/fuse-archive/package.nix
index 6fe0271e0591..cfdd1de9dfc5 100644
--- a/pkgs/by-name/fu/fuse-archive/package.nix
+++ b/pkgs/by-name/fu/fuse-archive/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fuse,
+  fuse3,
   libarchive,
   pkg-config,
   boost,
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-archive";
-  version = "1.10";
+  version = "1.22";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fuse-archive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fta/IYKWsB4ZuPOWtGO6p6l03eoRXaO0lIGaCU3SRag=";
+    hash = "sha256-uE+22ONNnPqAi8zBV0v3qu3um2gNoX4/jNUA7E+UQOE=";
   };
 
   postPatch = ''
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    fuse
+    fuse3
     libarchive
     boost
   ];
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = {
-    inherit (fuse.meta) platforms;
+    inherit (fuse3.meta) platforms;
     description = "Serve an archive or a compressed file as a read-only FUSE file system";
     homepage = "https://github.com/google/fuse-archive";
     changelog = "https://github.com/google/fuse-archive/releases/tag/v${finalAttrs.version}";
