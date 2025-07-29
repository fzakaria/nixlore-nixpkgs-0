From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages: drop libclc attributes that error
Date: Tue, 29 Jul 2025 14:58:32 +0000
Message-ID: <429382.patch.09492fa939d7@nixpkgs.nixlore.dev>
In-Reply-To: <429382@nixpkgs.nixlore.dev>
References: <429382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429382/commits/09492fa939d722d2e2e9180a8317ddc9f3145d69
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libclc requires a compatible version of spirv-llvm-translator.  If we
don't have such a version, we get an eval error.  This means that
OfBorg builds of llvmPackages sets where libclc is unavailable will
produce an eval error, which is very confusing.  To fix this, restrict
the libclc attribute to LLVM versions where it actually exists.

Link: https://github.com/NixOS/nixpkgs/pull/414615#issuecomment-3126935312
---
 pkgs/development/compilers/llvm/common/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index aa53be5b06b3..ce8caa3f01bf 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -477,12 +477,17 @@ let
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "16") {
       mlir = callPackage ./mlir { };
-      libclc = callPackage ./libclc { };
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
       bolt = callPackage ./bolt {
       };
     }
+    //
+      lib.optionalAttrs
+        (lib.versionAtLeast metadata.release_version "16" && lib.versionOlder metadata.release_version "20")
+        {
+          libclc = callPackage ./libclc { };
+        }
   );
 
   libraries = lib.makeExtensible (
