From: "frozolotl" <frozolotl@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: fix segfault when using both HIP and OSL
Date: Fri, 27 Mar 2026 16:35:49 +0000
Message-ID: <504149.patch.fbfca61834d2@nixpkgs.nixlore.dev>
In-Reply-To: <504149@nixpkgs.nixlore.dev>
References: <504149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504149/commits/fbfca61834d229e88f41fa96bf937f1ce6600349
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/llvm-conflict.patch | 18 ++++++++++++++++++
 pkgs/by-name/bl/blender/package.nix         |  5 ++++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bl/blender/llvm-conflict.patch

diff --git a/pkgs/by-name/bl/blender/llvm-conflict.patch b/pkgs/by-name/bl/blender/llvm-conflict.patch
new file mode 100644
index 000000000000..769cea7a1632
--- /dev/null
+++ b/pkgs/by-name/bl/blender/llvm-conflict.patch
@@ -0,0 +1,18 @@
+diff --git a/extern/hipew/src/util.h b/extern/hipew/src/util.h
+index 2aafc4b7f9..b9ed1c0cd3 100644
+--- a/extern/hipew/src/util.h
++++ b/extern/hipew/src/util.h
+@@ -40,11 +40,12 @@
+ #  define dynamic_library_close(lib)         FreeLibrary(lib)
+ #  define dynamic_library_find(lib, symbol)  GetProcAddress(lib, symbol)
+ #else
++#  define _GNU_SOURCE
+ #  include <dlfcn.h>
+ 
+ typedef void* DynamicLibrary;
+ 
+-#  define dynamic_library_open(path)         dlopen(path, RTLD_NOW)
++#  define dynamic_library_open(path)         dlmopen(LM_ID_NEWLM, path, RTLD_NOW)
+ #  define dynamic_library_close(lib)         dlclose(lib)
+ #  define dynamic_library_find(lib, symbol)  dlsym(lib, symbol)
+ #endif
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 19199e6d468a..21979ce6faef 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -126,7 +126,10 @@ stdenv'.mkDerivation (finalAttrs: {
   };
 
   # Minimal backport of hiprt 3.x support from https://projects.blender.org/blender/blender/pulls/144889
-  patches = lib.optional rocmSupport ./hiprt-3-compat.patch;
+  patches = lib.optionals rocmSupport [
+    ./hiprt-3-compat.patch
+    ./llvm-conflict.patch
+  ];
 
   postPatch =
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
