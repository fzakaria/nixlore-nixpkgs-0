From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mltonHEAD: 875f7912a0b135a9a7e86a04ecac9cacf0bfe5e5 -> 61baac7108fbd91413f0537b7a42d9a1023455f4
Date: Mon, 15 Dec 2025 20:03:12 +0000
Message-ID: <471128.patch.362f9770d9c3@nixpkgs.nixlore.dev>
In-Reply-To: <471128@nixpkgs.nixlore.dev>
References: <471128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471128/commits/362f9770d9c3338bb9183d5eba2bfa49d336d5bf
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index cc6559f07916..91d70e431ff3 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -33,7 +33,9 @@ rec {
   mltonHEAD = callPackage ./from-git-source.nix {
     mltonBootstrap = mlton20210117Binary;
     version = "HEAD";
-    rev = "875f7912a0b135a9a7e86a04ecac9cacf0bfe5e5";
-    sha256 = "sha256-/MIoVqqv8qrJPehU7VRFpXtAAo8UUzE3waEvB7WnS9A=";
+    rev = "61baac7108fbd91413f0537b7a42d9a1023455f4";
+    sha256 = "sha256-nWR7ZaXfKxeXfZ9IHipAQ39ASVtva4BeDHP3Zq8mqPo=";
+    # https://github.com/MLton/mlton/issues/631
+    doCheck = !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin);
   };
 }
