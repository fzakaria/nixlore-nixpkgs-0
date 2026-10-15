From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-authentication-service: build with Rust 1.97
Date: Thu, 15 Oct 2026 08:04:49 +0000
Message-ID: <574344.patch.2341441f76bb@nixpkgs.nixlore.dev>
In-Reply-To: <574344@nixpkgs.nixlore.dev>
References: <574344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574344/commits/2341441f76bb18ded85d0e8281d96695d38231f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: default rust version on 26.05 differs from
master and is too old to build MAS
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 964c1f09baca..633ddf2d1f09 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_97,
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpm_11,
@@ -20,7 +20,7 @@
 let
   pnpm = pnpm_11;
 in
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
   version = "1.27.0";
 
