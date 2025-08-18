From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] chez: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:06 +0000
Message-ID: <434642.patch.8153126f4992@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/8153126f4992c7c2a2ccffd428044584c3df7e56
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bugs no longer reproduce as of the latest release.
---
 pkgs/by-name/ch/chez/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
index f67861648dd5..7cfb7e682c43 100644
--- a/pkgs/by-name/ch/chez/package.nix
+++ b/pkgs/by-name/ch/chez/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  llvmPackages_17,
   fetchurl,
   coreutils,
   cctools,
@@ -13,13 +12,6 @@
   testers,
 }@args:
 
-let
-  # x64 darwin fails with invalid memory reference with clang-18 & 19.
-  # https://github.com/cisco/ChezScheme/issues/896
-  # aarch64 darwin fails to execute `system` calls with clang-18 & 19.
-  # https://github.com/cisco/ChezScheme/issues/928
-  stdenv = if args.stdenv.hostPlatform.isDarwin then llvmPackages_17.stdenv else args.stdenv;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chez-scheme";
   version = "10.2.0";
