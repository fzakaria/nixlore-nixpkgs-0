From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warp-lang: unbreak on darwin
Date: Fri, 14 Nov 2025 12:01:45 +0000
Message-ID: <461547.patch.2c7b73feaff8@nixpkgs.nixlore.dev>
In-Reply-To: <461547@nixpkgs.nixlore.dev>
References: <461547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461547/commits/2c7b73feaff8bef2e2365a4bda438ca20361a026
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-lang/darwin-libcxx.patch          | 8 --------
 pkgs/development/python-modules/warp-lang/default.nix     | 1 -
 2 files changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch b/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
index beda9f58e6de..8b1cb03afea0 100644
--- a/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
+++ b/pkgs/development/python-modules/warp-lang/darwin-libcxx.patch
@@ -2,14 +2,6 @@ diff --git a/warp/build_dll.py b/warp/build_dll.py
 index 2218ff13..53786017 100644
 --- a/warp/build_dll.py
 +++ b/warp/build_dll.py
-@@ -408,6 +408,7 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: Optional[
-         cpp_includes += f' -I"{warp_home_path.parent}/_build/host-deps/llvm-project/release-{arch}/include"'
-         cuda_includes = f' -I"{cuda_home}/include"' if cu_path else ""
-         includes = cpp_includes + cuda_includes
-+        includes += " -isystem @LIBCXX_DEV@/include/c++/v1"
- 
-         if sys.platform == "darwin":
-             version = f"--target={arch}-apple-macos11"
 @@ -441,6 +442,7 @@ def build_dll_for_arch(args, dll_path, cpp_paths, cu_path, arch, libs: Optional[
                  build_cmd = f'{cpp_compiler} {cpp_flags} -c "{cpp_path}" -o "{cpp_out}"'
                  run_cmd(build_cmd)
diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 0f90b01b2801..5d1fe215090b 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -67,7 +67,6 @@ buildPythonPackage {
   ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     (replaceVars ./darwin-libcxx.patch {
-      LIBCXX_DEV = llvmPackages.libcxx.dev;
       LIBCXX_LIB = llvmPackages.libcxx;
     })
 
