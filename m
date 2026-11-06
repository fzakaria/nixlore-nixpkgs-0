From: "Ethan Woodbury" <42052950+ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: put SYCL headers on the C++ include path
Date: Fri, 06 Nov 2026 08:38:13 +0000
Message-ID: <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926/commits/9045700344b8ff25a5d0d3b78957756670b6fadb
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extraPackages adds the dev output and opencl-headers through the stdenv
setup hook, so intel-llvm.stdenv can include <sycl/sycl.hpp>. nix shell
does not set NIX_CFLAGS_COMPILE, and clang++ -fsycl then fails to find
that header. oneDNN's dnnl_sycl.hpp turns the same miss into
#error "Unsupported compiler". sycl/detail/cl.h includes <CL/cl.h>, so
the OpenCL headers are required too.

Append the includes to libcxx-cxxflags with -cxx-isystem. stl_wrappers
comes before libstdc++, because those headers #include_next <cstdlib>
and the others and supply the device versions. The rest of dev/include
stays after the C++ stdlib, so llvm/ and clang/ are not searched ahead
of buildInputs. cc-cflags would apply the headers to C compiles.

opencl-headers comes from unwrapped.passthru, so an override of the
compiler's headers follows into the wrapper.

The passthru tests clear NIX_CFLAGS_COMPILE so the setup hook cannot
hide a missing flag, and compile std::div and std::complex in a kernel.

Assisted-by: Grok Build (Grok 4.7)
---
 pkgs/by-name/in/intel-llvm/package.nix   | 15 ++++++++-
 pkgs/by-name/in/intel-llvm/tests.nix     | 43 +++++++++++++++++++++++-
 pkgs/by-name/in/intel-llvm/unwrapped.nix |  4 +++
 3 files changed, 60 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index 7820fb6a82a8..f6742da8207c 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -117,6 +117,19 @@ let
         echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
         ln -s "${lib.getLib self.unwrapped}/lib/clang/${self.llvmMajorVersion}/include" "$rsrc"
         ln -s "${lib.getLib self.unwrapped}/lib/clang/${self.llvmMajorVersion}/lib" "$rsrc"
+        # C++ only. stl_wrappers #include_next <cstdlib> and others, so that
+        # directory has to come before libstdc++. The rest of dev/include stays
+        # after it, or llvm/ and clang/ would be searched ahead of buildInputs.
+        # sycl/detail/cl.h includes <CL/cl.h>.
+        prior=$(mktemp)
+        cat $out/nix-support/libcxx-cxxflags > "$prior"
+        {
+          include -cxx-isystem "${self.unwrapped.dev}/include/sycl/stl_wrappers"
+          cat "$prior"
+        } > $out/nix-support/libcxx-cxxflags
+        rm "$prior"
+        include -cxx-isystem "${self.unwrapped.dev}/include" >> $out/nix-support/libcxx-cxxflags
+        include -cxx-isystem "${self.unwrapped.opencl-headers}/include" >> $out/nix-support/libcxx-cxxflags
       ''
       + (lib.concatStrings (
         lib.mapAttrsToList (k: v: ''
@@ -133,7 +146,7 @@ let
       '');
 
       extraPackages =
-        # We need to explicitly link to the dev package to get headers like sycl.hpp
+        # SYCL runtime for stdenv. The headers are on libcxx-cxxflags above.
         [ self.unwrapped.dev ] # TODO: This needs to be from targetPackages once the package gets cross support
         # OpenCL and such need to be passed through
         ++ self.unwrapped.propagatedBuildInputs;
diff --git a/pkgs/by-name/in/intel-llvm/tests.nix b/pkgs/by-name/in/intel-llvm/tests.nix
index 91176edfab67..15263618858f 100644
--- a/pkgs/by-name/in/intel-llvm/tests.nix
+++ b/pkgs/by-name/in/intel-llvm/tests.nix
@@ -19,12 +19,32 @@ let
     '';
   };
 
+  # std::div and std::complex in a kernel need include/sycl/stl_wrappers
+  # ahead of libstdc++. Otherwise the real <cstdlib> is used and the device
+  # compiler rejects it as an undefined function.
+  stlWrappersSrc = writeTextFile {
+    name = "stl-wrappers.cpp";
+    text = ''
+      #include <sycl/sycl.hpp>
+      #include <complex>
+      #include <cstdlib>
+
+      int main() {
+        sycl::queue{}.single_task([] { (void)std::div(7, 3); });
+        sycl::queue{}.parallel_for(sycl::nd_range<1>{1, 1}, [](sycl::nd_item<1> it) {
+          (void)sycl::reduce_over_group(it.get_group(), std::complex<float>{}, sycl::plus<>());
+        });
+      }
+    '';
+  };
+
   targets = [
     # SPIR-V is a bit of a special case; it's always available
     # and needs no device libraries.
     {
       name = "spir64";
       flags = [ ];
+      checkStlWrappers = true;
     }
     # ...unless the new offload driver is used, which links them at compile
     # time and errors out if they can't be found.
@@ -32,6 +52,14 @@ let
       name = "spir64-new-offload-driver";
       flags = [ "--offload-new-driver" ];
     }
+    # Same compile as spir64, with the setup hook's NIX_CFLAGS_COMPILE cleared.
+    # libcxx-cxxflags has to provide <sycl/sycl.hpp> and <CL/cl.h> on its own.
+    {
+      name = "spir64-without-setup-cflags";
+      flags = [ ];
+      ignoreSetupHookCflags = true;
+      checkStlWrappers = true;
+    }
   ]
   ++ lib.optional (lib.elem "native_cpu" backends) {
     name = "native_cpu";
@@ -54,7 +82,12 @@ let
   };
 
   mkTest =
-    { name, flags }:
+    {
+      name,
+      flags,
+      ignoreSetupHookCflags ? false,
+      checkStlWrappers ? false,
+    }:
     stdenv.mkDerivation {
       name = "intel-llvm-test-sycl-compile-${name}";
 
@@ -64,7 +97,15 @@ let
 
       buildPhase = ''
         echo "Checking if a SYCL program can be built for ${name}..."
+        ${lib.optionalString ignoreSetupHookCflags ''
+          export NIX_CFLAGS_COMPILE=
+          export NIX_CFLAGS_COMPILE_BEFORE=
+        ''}
         clang++ -fsycl ${lib.escapeShellArgs flags} $src -o test
+        ${lib.optionalString checkStlWrappers ''
+          echo "Checking std::div and std::complex in a kernel for ${name}..."
+          clang++ -fsycl ${lib.escapeShellArgs flags} ${stlWrappersSrc} -o stl-wrappers
+        ''}
       '';
 
       installPhase = ''
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index aa9a359b6c81..2d48b45107f5 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -357,6 +357,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     inherit unified-runtime;
 
+    # The wrapper's -cxx-isystem must use the same opencl-headers this build
+    # propagated. A second argument on the wrapper can be overridden apart from it.
+    inherit opencl-headers;
+
     # This is for easily referencing version-compatible LLVM libraries
     # and tools that aren't built in this derivation,
     # as well as nix tooling, such as the stdenv.
