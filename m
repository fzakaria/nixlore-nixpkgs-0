From: "Asa Paparo" <asapaparo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa-libclc: fix cross compilation
Date: Mon, 17 Aug 2026 22:59:14 +0000
Message-ID: <553742.patch.0ee689088f74@nixpkgs.nixlore.dev>
In-Reply-To: <553742@nixpkgs.nixlore.dev>
References: <553742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553742/commits/0ee689088f74c1a1d2a82e76379174abe663c7c2
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle cross compilation for mesa-libclc by getting llvmPackages and
spirv-llvm-translator from buildPackages.
---
 pkgs/by-name/me/mesa-libclc/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/mesa-libclc/package.nix b/pkgs/by-name/me/mesa-libclc/package.nix
index 9bc61617264e..691a22e8e3fb 100644
--- a/pkgs/by-name/me/mesa-libclc/package.nix
+++ b/pkgs/by-name/me/mesa-libclc/package.nix
@@ -6,17 +6,18 @@
   cmake,
   llvmPackages_22,
   mesa,
-  spirv-llvm-translator,
+  buildPackages,
 }:
 let
-  spirv-llvm-translator' = spirv-llvm-translator.override {
-    inherit (llvmPackages_22) llvm;
+  llvmPackages_22' = buildPackages.llvmPackages_22;
+  spirv-llvm-translator' = buildPackages.spirv-llvm-translator.override {
+    inherit (llvmPackages_22') llvm;
   };
   tools = buildEnv {
     name = "mesa-libclc-tools";
     paths = [
-      llvmPackages_22.clang-unwrapped
-      llvmPackages_22.llvm
+      llvmPackages_22'.clang-unwrapped
+      llvmPackages_22'.llvm
     ];
     pathsToLink = [ "/bin" ];
   };
