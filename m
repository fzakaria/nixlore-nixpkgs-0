From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openblas: use --replace-fail substitution
Date: Wed, 08 Oct 2025 23:06:24 +0000
Message-ID: <450106.patch.e015f2cc80fc@nixpkgs.nixlore.dev>
In-Reply-To: <450106@nixpkgs.nixlore.dev>
References: <450106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450106/commits/e015f2cc80fc85959a34d6e4366b2be00e7eabb9
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index d3de85b2b936..9c186314130d 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -196,7 +196,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # cc1: error: invalid feature modifier 'sve2' in '-march=armv8.5-a+sve+sve2+bf16'
-    substituteInPlace Makefile.arm64 --replace "+sve2+bf16" ""
+    substituteInPlace Makefile.arm64 --replace-fail "+sve2+bf16" ""
   '';
 
   inherit blas64;
