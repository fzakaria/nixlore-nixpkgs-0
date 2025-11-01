From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages.llvm: remove workaround for LLVMgold-path.patch
Date: Sat, 01 Nov 2025 20:17:22 +0000
Message-ID: <457624.patch.368f14b5011a@nixpkgs.nixlore.dev>
In-Reply-To: <457624@nixpkgs.nixlore.dev>
References: <457624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457624/commits/368f14b5011a5f19415b7cb2814be0d2c636a8bd
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to overrideScope support for llvmPackages, LLVMgold-path.patch
would point at a non-overridden LLVM and needed replaced.

Now that we use overrideScope we can drop this patch.
---
 pkgs/development/rocm-modules/6/llvm/default.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index 3b03a66574c2..cd788383b96f 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -213,12 +213,7 @@ let
         echo 'export CXX=clang++' >> $out/nix-support/setup-hook
       '';
   # Removes patches which either aren't desired, or don't apply against ROCm LLVM
-  removeInapplicablePatches =
-    x:
-    (
-      (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (baseNameOf x))
-      || (lib.strings.hasSuffix "clang-at-least-16-LLVMgold-path.patch" (baseNameOf x))
-    );
+  removeInapplicablePatches = x: (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (baseNameOf x));
   tablegenUsage = x: !(lib.strings.hasInfix "llvm-tblgen" x);
   llvmTargetsFlag = "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${
     {
@@ -387,11 +382,6 @@ overrideLlvmPackagesRocm (s: {
               url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
               relative = "clang";
             })
-            # FIXME: Temporarily kept for rebuild avoidance
-            # Should be dropped in followup and we no longer need to filter out the original application
-            (replaceVars ./../../../compilers/llvm/common/clang/clang-at-least-16-LLVMgold-path.patch {
-              libllvmLibdir = "${s.final.libllvm.lib}/lib";
-            })
           ];
           hardeningDisable = [ "all" ];
           nativeBuildInputs = old.nativeBuildInputs ++ [
