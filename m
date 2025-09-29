From: "Luna" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] llvmPackages.libcxx: clean up rebuild avoidance
Date: Mon, 29 Sep 2025 04:13:36 +0000
Message-ID: <447071.patch.43135fcdc6fe@nixpkgs.nixlore.dev>
In-Reply-To: <447071@nixpkgs.nixlore.dev>
References: <447071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447071/commits/43135fcdc6febccb497ad7039571c9989fd6689e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index b59161683842..be38ae92d8ec 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -143,9 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs utils/cat_files.py
   '';
 
-  # TODO: Remove on `staging`.
-  patches = [ ];
-
   nativeBuildInputs = [
     cmake
     ninja
