From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warp-lang: 1.10.0 -> 1.10.1
Date: Wed, 03 Dec 2025 10:11:48 +0000
Message-ID: <467427.patch.e74ec9c365ae@nixpkgs.nixlore.dev>
In-Reply-To: <467427@nixpkgs.nixlore.dev>
References: <467427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467427/commits/e74ec9c365ae39e9ecc38ee50baad5402750f85a
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warp-lang/default.nix       | 6 +++---
 .../development/python-modules/warp-lang/dynamic-link.patch | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index ca97757e3ff3..e4daa99ba064 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   jax,
   lib,
-  llvmPackages, # TODO: use llvm 21 in 1.10, see python-packages.nix
+  llvmPackages,
   numpy,
   pkgsBuildHost,
   python,
@@ -39,7 +39,7 @@ let
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
   stdenv = throw "Use effectiveStdenv instead of stdenv directly, as it may be replaced by cudaPackages.backendStdenv";
 
-  version = "1.10.0";
+  version = "1.10.1";
 
   libmathdx = callPackage ./libmathdx.nix { };
 in
@@ -59,7 +59,7 @@ buildPythonPackage {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${version}";
-    hash = "sha256-9OEyYdVq+/SzxHfNT+sa/YeBKklaUfpKUiJZuiuzxhQ=";
+    hash = "sha256-knVkMlD3zNvayc7WBBFjbx1bwY4S+u+STiA7odm+8UQ=";
   };
 
   patches = lib.optionals standaloneSupport [
diff --git a/pkgs/development/python-modules/warp-lang/dynamic-link.patch b/pkgs/development/python-modules/warp-lang/dynamic-link.patch
index 70a65c3d5fba..61a13f23983a 100644
--- a/pkgs/development/python-modules/warp-lang/dynamic-link.patch
+++ b/pkgs/development/python-modules/warp-lang/dynamic-link.patch
@@ -13,7 +13,7 @@ index 1aa8631a..2304ce1f 100644
 -        else:
 -            # obtain Clang and LLVM libraries from packman
 -            fetch_prebuilt_libraries(arch)
--            libpath = os.path.join(base_path, f"_build/host-deps/llvm-project/release-{arch}/lib")
+-            libpath = os.path.join(base_path, "_build", "host-deps", "llvm-project", f"release-{arch}", "lib")
 -
 -        libs = []
 -
