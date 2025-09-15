From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] graphite2: use llvm-libgcc
Date: Mon, 15 Sep 2025 05:03:01 +0000
Message-ID: <443065.patch.d46ed39861f5@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/d46ed39861f55ecbc39b2662623ee793a47185c9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/silgraphite/graphite2.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index b5ed5a969db7..61a8d84bde59 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -34,11 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
   ]
-  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
-    llvmPackages.compiler-rt.override {
-      doFakeLibgcc = true;
-    }
-  );
+  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) llvmPackages.llvm-libgcc;
 
   patches = [
     # Fix build with gcc15
