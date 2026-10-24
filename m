From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages.compiler-rt: fix darwin ASan startup
Date: Sat, 24 Oct 2026 13:28:36 +0000
Message-ID: <578326.patch.9438a7cab0fe@nixpkgs.nixlore.dev>
In-Reply-To: <578326@nixpkgs.nixlore.dev>
References: <578326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578326/commits/9438a7cab0fef4ecfbc254fc9ae2aee80132c1fe
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent dyld_shared_cache_iterate_text_swift calls malloc, re-entering
ASan initialization and deadlocking.

https://github.com/llvm/llvm-project/pull/182943

The fix is already backported upstream to LLVM 22.
---
 .../compilers/llvm/common/compiler-rt/default.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 0dac2d3da2ac..0699280c0e53 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -120,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
     hash = "sha256-Av6CN95XjdUagIKh3AAjD0UK8r01fDz0cD0BLjZ70dg=";
     relative = "compiler-rt";
+  })
+  # Avoid recursive sanitizer initialization through dyld's allocating shared-cache traversal.
+  ++ lib.optional (lib.versionOlder release_version "22") (fetchpatch {
+    url = "https://github.com/llvm/llvm-project/commit/2e7d07a33725a82ecfc514e27f047ece3ff13d4c.patch";
+    hash = "sha256-66NzQcr91mM51titM3HlRXt6HUz1pGCXdXDh3lX1loA=";
+    relative = "compiler-rt";
   });
 
   nativeBuildInputs = [
