From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: fix build on darwin
Date: Wed, 21 Oct 2026 15:40:40 +0000
Message-ID: <576895.patch.b67ddb28b4d7@nixpkgs.nixlore.dev>
In-Reply-To: <576895@nixpkgs.nixlore.dev>
References: <576895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576895/commits/b67ddb28b4d747f98bc28d719ca19671d04fb11a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macos_defconfig enables readahead, which needs posix_fadvise that macOS
lacks. Backport the upstream commit dropping it from the macOS config.
---
 pkgs/by-name/to/toybox/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index 23ed817bafeb..f86ebc427657 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   which,
   buildPackages,
   libxcrypt,
@@ -26,6 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eZz8s0+jUMGZ3QJ4vX3nXGl+JFJhqfvxDaNJQ8RTHLk=";
   };
 
+  patches = [
+    # fix darwin build
+    (fetchpatch2 {
+      name = "macos-drop-readahead.patch";
+      url = "https://github.com/landley/toybox/commit/6a0c0ef5eeb2c43e4feef9781398c1718b8bddcb.patch";
+      hash = "sha256-KSHWHmLXSieyTHshTbYbTOi/DW27X+iAQnxes7uszwQ=";
+    })
+  ];
+
   depsBuildBuild = optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     buildPackages.stdenv.cc
   ];
