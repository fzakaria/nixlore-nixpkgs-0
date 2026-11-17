From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt: only patch Python scripts for native compilation to prevent infinite recursion
Date: Tue, 17 Nov 2026 17:54:09 +0000
Message-ID: <589599.patch.de89d2c23250@nixpkgs.nixlore.dev>
In-Reply-To: <589599@nixpkgs.nixlore.dev>
References: <589599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589599/commits/de89d2c2325059b3563c6751e1b3c88104ca11d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 5f5fdaa44fa6..941e73787e42 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -139,9 +139,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals
       # python3 is only used to patch shebangs for helper scripts, only include it if possible
-      (havePython3 && !stdenv.hostPlatform.useLLVM)
+      # Using it in cross-compilation causes infinite recursion through stdenv
+      (havePython3 && !stdenv.hostPlatform.useLLVM && stdenv.hostPlatform == stdenv.buildPlatform)
       [
-        python3 # FIXME: infinite recursion for pkgsLLVM
+        python3
       ]
     ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
     ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
