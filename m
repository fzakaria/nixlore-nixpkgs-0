From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-graphics-compiler: remove buildWithPatches flag and always use patches
Date: Fri, 05 Sep 2025 22:33:29 +0000
Message-ID: <440534.patch.d026dc08a40a@nixpkgs.nixlore.dev>
In-Reply-To: <440534@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534/commits/d026dc08a40a773192cba9fdbd0ce7d473134c92
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 00ff791d94ec..8b368585fa6d 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -14,8 +14,6 @@
   spirv-tools,
   spirv-headers,
   spirv-llvm-translator,
-
-  buildWithPatches ? true,
 }:
 
 let
@@ -27,7 +25,7 @@ let
   };
 
   inherit (llvmPackages_15) lld llvm;
-  inherit (if buildWithPatches then opencl-clang else llvmPackages_15) clang libclang;
+  inherit (opencl-clang) clang libclang;
   spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
 
   # Handholding the braindead build script
