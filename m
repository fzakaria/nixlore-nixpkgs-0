From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: use lib.meta.availableOn instead of .meta.available
Date: Tue, 16 Jun 2026 20:32:05 +0000
Message-ID: <532455.patch.9fab80f91ec9@nixpkgs.nixlore.dev>
In-Reply-To: <532455@nixpkgs.nixlore.dev>
References: <532455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532455/commits/9fab80f91ec9f12f7c0b551f15a1169563991e91
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/515101

Co-Authored-by: Nikola Knezevic <nikola@knezevic.ch>
---
 pkgs/by-name/d2/d2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 2083939d66aa..a5a867984735 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
@@ -38,7 +39,7 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = lib.optionals libdrm.meta.available [
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [
     libgbm
     playwright-driver.browsers
   ];
