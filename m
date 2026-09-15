From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvmPackages.clang-tools: add test for clang-tidy
Date: Tue, 15 Sep 2026 00:50:32 +0000
Message-ID: <563394.patch.5bf21ff317f3@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394/commits/5bf21ff317f377d7dd3e417e3b583d15852a3a4d
X-GitHub-Login: tmuehlbacher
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
