From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt: fix eval of pkgsStatic on darwin
Date: Fri, 16 Oct 2026 05:17:21 +0000
Message-ID: <574706.patch.64e8fa720891@nixpkgs.nixlore.dev>
In-Reply-To: <574706@nixpkgs.nixlore.dev>
References: <574706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574706/commits/64e8fa72089168691775da3e574e806d09854952
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 3e051ad2c88e..0dac2d3da2ac 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -129,9 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
   buildInputs =
-    lib.optionals (!stdenv.hostPlatform.useLLVM) [
-      python3 # FIXME: infinite recursion for pkgsLLVM
-    ]
+    lib.optionals
+      (!stdenv.hostPlatform.useLLVM && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic))
+      [
+        python3 # FIXME: infinite recursion for pkgsLLVM
+      ]
     ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
     ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
 
