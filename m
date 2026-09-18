From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] llvmPackages.compiler-rt: fix python script shebangs
Date: Fri, 18 Sep 2026 22:24:32 +0000
Message-ID: <564731.patch.1ab2a3ff79f2@nixpkgs.nixlore.dev>
In-Reply-To: <564731@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731/commits/1ab2a3ff79f2031c9dcabb961ce2c0b72380d194
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index e04c667ff0ca..fb3f7eb49515 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -128,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
   buildInputs =
-    lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
+    lib.optionals (!stdenv.hostPlatform.useLLVM) [
+      python3 # FIXME: infinite recursion for pkgsLLVM
+    ]
+    ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
     ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
 
   strictDeps = true;
