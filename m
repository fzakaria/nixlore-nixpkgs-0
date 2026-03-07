From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: fix build on aarch64-linux
Date: Sat, 07 Mar 2026 12:15:34 +0000
Message-ID: <497538.patch.654b6d619756@nixpkgs.nixlore.dev>
In-Reply-To: <497538@nixpkgs.nixlore.dev>
References: <497538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497538/commits/654b6d6197567213a5927346b1e97e76a8c5ef19
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/497522
---
 pkgs/development/libraries/science/math/openblas/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 9c186314130d..e2cc262d418e 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -194,11 +194,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-YBR81GOLnTsc0g1SZL+j31/OFucJrBRFqtOTV8lcy8U=";
   };
 
-  postPatch = ''
-    # cc1: error: invalid feature modifier 'sve2' in '-march=armv8.5-a+sve+sve2+bf16'
-    substituteInPlace Makefile.arm64 --replace-fail "+sve2+bf16" ""
-  '';
-
   inherit blas64;
 
   # Some hardening features are disabled due to sporadic failures in
