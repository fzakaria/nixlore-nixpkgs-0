From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang_multi: include GCC runtime libraries in the sysroot
Date: Sun, 08 Nov 2026 21:03:57 +0000
Message-ID: <585107.patch.6dc871e3dfa4@nixpkgs.nixlore.dev>
In-Reply-To: <585107@nixpkgs.nixlore.dev>
References: <585107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585107/commits/6dc871e3dfa4011339fe0e6aff012c87b9f76fca
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/compilers/llvm/multi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/multi.nix b/pkgs/development/compilers/llvm/multi.nix
index 448ee461ad69..ac238ee0238a 100644
--- a/pkgs/development/compilers/llvm/multi.nix
+++ b/pkgs/development/compilers/llvm/multi.nix
@@ -15,6 +15,7 @@ let
 
       chmod u+rw -R $out/lib
       cp -r ${basegcc.libc}/lib/* $(ls -d $out/lib/gcc/*/*)
+      cp -r ${basegcc.cc.lib}/lib/* $(ls -d $out/lib/gcc/*/*)
     '';
   gcc_multi_sysroot =
     runCommand "gcc-multi-sysroot"
