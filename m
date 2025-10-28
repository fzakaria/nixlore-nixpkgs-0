From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.warp-lang: dynamic link llvm and clang-cpp
Date: Tue, 28 Oct 2025 14:52:21 +0000
Message-ID: <456471.patch.bde133813053@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471/commits/bde133813053445a0485231aaf61354f3b18a6be
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-lang/llvm-libs.patch    | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/llvm-libs.patch b/pkgs/development/python-modules/warp-lang/llvm-libs.patch
index 9eaf4e1ee023..60c967004001 100644
--- a/pkgs/development/python-modules/warp-lang/llvm-libs.patch
+++ b/pkgs/development/python-modules/warp-lang/llvm-libs.patch
@@ -1,8 +1,8 @@
 diff --git a/build_llvm.py b/build_llvm.py
-index aee0a9f1..6b9806c9 100644
+index aee0a9f1..20cfe8f3 100644
 --- a/build_llvm.py
 +++ b/build_llvm.py
-@@ -350,25 +350,19 @@ def build_warp_clang_for_arch(args, lib_name: str, arch: str) -> None:
+@@ -350,33 +350,23 @@ def build_warp_clang_for_arch(args, lib_name: str, arch: str) -> None:
  
          clang_dll_path = os.path.join(build_path, f"bin/{lib_name}")
  
@@ -15,18 +15,14 @@ index aee0a9f1..6b9806c9 100644
 -            fetch_prebuilt_libraries(arch)
 -            libpath = os.path.join(base_path, f"_build/host-deps/llvm-project/release-{arch}/lib")
 -
-+        # obtain Clang and LLVM libraries from the local build
-         libs = []
+-        libs = []
 -
 -        for _, _, libraries in os.walk(libpath):
 -            libs.extend(libraries)
 -            break  # just the top level contains library files
++        libs = ["LLVM", "clang-cpp"]
 +        install_paths = ["@LLVM_LIB@", "@LIBCLANG_LIB@"]
 +        libpaths = [os.path.join(install_path, "lib") for install_path in install_paths]
-+        for libpath in libpaths:
-+            for _, _, libraries in os.walk(libpath):
-+                libs.extend(libraries)
-+                break  # just the top level contains library files
  
          if os.name == "nt":
              libs.append("Version.lib")
@@ -34,9 +30,10 @@ index aee0a9f1..6b9806c9 100644
 -            libs.append(f'/LIBPATH:"{libpath}"')
 +            libs.extend(f'/LIBPATH:"{libpath}"' for libpath in libpaths)
          else:
-             libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]
+-            libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]
++            libs = [f"-l{lib}" for lib in libs]
              if sys.platform == "darwin":
-@@ -376,7 +370,8 @@ def build_warp_clang_for_arch(args, lib_name: str, arch: str) -> None:
+                 libs += libs  # prevents unresolved symbols due to link order
              else:
                  libs.insert(0, "-Wl,--start-group")
                  libs.append("-Wl,--end-group")
