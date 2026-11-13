From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atac: 0.23.1 -> 0.24.0
Date: Fri, 13 Nov 2026 16:30:07 +0000
Message-ID: <587754.patch.0fdc6938d422@nixpkgs.nixlore.dev>
In-Reply-To: <587754@nixpkgs.nixlore.dev>
References: <587754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587754/commits/0fdc6938d422a8447ec959d9e52b4429ef0b170b
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Julien-cpsn/ATAC/compare/v0.23.1...v0.24.0
---
 pkgs/by-name/at/atac/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atac/package.nix b/pkgs/by-name/at/atac/package.nix
index 51f80a399533..4937ce01ee36 100644
--- a/pkgs/by-name/at/atac/package.nix
+++ b/pkgs/by-name/at/atac/package.nix
@@ -3,22 +3,23 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  cacert,
   oniguruma,
   installShellFiles,
   writableTmpDirAsHomeHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atac";
-  version = "0.23.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "Julien-cpsn";
     repo = "ATAC";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-P/m0iDXRymx2fCh11TdryvCFcsE2xxArpcacCty/kWs=";
+    hash = "sha256-8UasKiDLUoUJm+BCSntoLOkAZi7Z5OTN7DA4wPQOVUg=";
   };
 
-  cargoHash = "sha256-h3mOVYvtXPpu2zRgKtvFSQe4BSzXm0RreUgwExvL+fI=";
+  cargoHash = "sha256-CYsyvHRgoUqymPALDeTj0YDyPY2d58xuh33Br92f7Ec=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -26,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   buildInputs = [ oniguruma ];
 
   env = {
