From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyfetch: wrap neowofetch in a shell script, not binary
Date: Wed, 27 Aug 2025 11:32:05 +0000
Message-ID: <437482.patch.5b176f1ea921@nixpkgs.nixlore.dev>
In-Reply-To: <437482@nixpkgs.nixlore.dev>
References: <437482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437482/commits/5b176f1ea921476ca6b75bada380784cc5a21a26
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 92ac46b0b59f..32a2a7a474df 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
-  makeBinaryWrapper,
+  makeWrapper,
   pciutils,
   versionCheckHook,
   nix-update-script,
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    makeBinaryWrapper
+    makeWrapper
   ];
 
   # NOTE: The HyFetch project maintains an updated version of neofetch renamed
