From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] llvmPackages.clang-tools: add test for clang-tidy
Date: Thu, 17 Sep 2026 10:09:25 +0000
Message-ID: <564161.patch.4ff6b36aed80@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/4ff6b36aed80eb145e3489148781d88ef59e58ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the wrapper's bash script was broken, clang-tidy would have failed
to check a project with an include such as assert.h because it wouldn't
have been able to find that header file.
---
 .../compilers/llvm/common/clang-tools/default.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 74523db10b80..4fab7f98164d 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -66,9 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests =
     let
       src = writeText "main.cpp" ''
+        #include <assert.h>
         #include <iostream>
 
         int main() {
+          assert(true);
           std::cout << "Hi!";
         }
       '';
@@ -79,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
         ${finalAttrs.finalPackage}/bin/clangd  --check=${src}
         touch $out
       '';
+      smokeOkClangTidy = runCommand "clang-tidy-test-smoke-ok" { } ''
+        ${finalAttrs.finalPackage}/bin/clang-tidy ${src}
+        touch $out
+      '';
       smokeErr = runCommand "clang-tools-test-smoke-err" { } ''
         (${finalAttrs.finalPackage}/bin/clangd --query-driver='**' --check=${src} 2>&1 || true) \
             | grep 'use of undeclared identifier'
