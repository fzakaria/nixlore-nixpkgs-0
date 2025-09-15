From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sourceHighlight: use llvm-libgcc
Date: Mon, 15 Sep 2025 05:03:00 +0000
Message-ID: <443065.patch.df157711b722@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/df157711b72244d041d4803bf8638b75009b4f9c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourceHighlight/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/sourceHighlight/package.nix b/pkgs/by-name/so/sourceHighlight/package.nix
index 07eb5ac9f8d5..c2c1bc4b3542 100644
--- a/pkgs/by-name/so/sourceHighlight/package.nix
+++ b/pkgs/by-name/so/sourceHighlight/package.nix
@@ -62,11 +62,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost
   ]
-  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
-    llvmPackages.compiler-rt.override {
-      doFakeLibgcc = true;
-    }
-  );
+  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) llvmPackages.llvm-libgcc;
 
   configureFlags = [
     "--with-boost=${boost.out}"
