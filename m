From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_nvcc: use our own nvcc.profile
Date: Fri, 05 Dec 2025 02:03:25 +0000
Message-ID: <467976.patch.56ac831ab5e7@nixpkgs.nixlore.dev>
In-Reply-To: <467976@nixpkgs.nixlore.dev>
References: <467976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467976/commits/56ac831ab5e71116cc5c7f8134a83dab59292b5e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../packages/cuda_nvcc/package.nix            | 352 +++++++-----------
 .../cuda-modules/packages/cuda_nvcc/tests.nix |   9 +
 2 files changed, 151 insertions(+), 210 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
index 55d288f82b7d..222aeae2e568 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
@@ -33,218 +33,150 @@ buildRedist (finalAttrs: {
   # Entries here will be in nativeBuildInputs when cuda_nvcc is in nativeBuildInputs
   propagatedBuildInputs = [ setupCudaHook ];
 
-  # Patch the nvcc.profile.
-  # Syntax:
-  # - `=` for assignment,
-  # - `?=` for conditional assignment,
-  # - `+=` to "prepend",
-  # - `=+` to "append".
-
+  # We create nvcc.profile explicitly to avoid the need to do complicated, in-place modifications.
   # Cf. https://web.archive.org/web/20220912081901/https://developer.download.nvidia.com/compute/DevZone/docs/html/C/doc/nvcc.pdf
-
-  # We set all variables with the lowest priority (=+), but we do force
-  # nvcc to use the fixed backend toolchain. Cf. comments in
-  # backend-stdenv.nix
-
-  # As an example, here's the nvcc.profile for CUDA 11.8-12.4 (yes, that is a leading newline):
-
-  #
-  # TOP              = $(_HERE_)/..
-  #
-  # NVVMIR_LIBRARY_DIR = $(TOP)/$(_NVVM_BRANCH_)/libdevice
-  #
-  # LD_LIBRARY_PATH += $(TOP)/lib:
-  # PATH            += $(TOP)/$(_NVVM_BRANCH_)/bin:$(_HERE_):
-  #
-  # INCLUDES        +=  "-I$(TOP)/$(_TARGET_DIR_)/include" $(_SPACE_)
-  #
-  # LIBRARIES        =+ $(_SPACE_) "-L$(TOP)/$(_TARGET_DIR_)/lib$(_TARGET_SIZE_)/stubs" "-L$(TOP)/$(_TARGET_DIR_)/lib$(_TARGET_SIZE_)"
-  #
-  # CUDAFE_FLAGS    +=
-  # PTXAS_FLAGS     +=
-
-  # And here's the nvcc.profile for CUDA 12.5:
-
-  #
-  # TOP              = $(_HERE_)/..
-  #
-  # CICC_PATH        = $(TOP)/nvvm/bin
-  # CICC_NEXT_PATH   = $(TOP)/nvvm-next/bin
-  # NVVMIR_LIBRARY_DIR = $(TOP)/nvvm/libdevice
-  #
-  # LD_LIBRARY_PATH += $(TOP)/lib:
-  # PATH            += $(CICC_PATH):$(_HERE_):
-  #
-  # INCLUDES        +=  "-I$(TOP)/$(_TARGET_DIR_)/include" $(_SPACE_)
-  #
-  # LIBRARIES        =+ $(_SPACE_) "-L$(TOP)/$(_TARGET_DIR_)/lib$(_TARGET_SIZE_)/stubs" "-L$(TOP)/$(_TARGET_DIR_)/lib$(_TARGET_SIZE_)"
-  #
-  # CUDAFE_FLAGS    +=
-  # PTXAS_FLAGS     +=
-
   postInstall =
-    let
-      # TODO: Should we also patch the LIBRARIES line's use of $(TOP)/$(_TARGET_DIR_)?
-      oldNvvmDir = lib.concatStringsSep "/" (
-        [ "$(TOP)" ]
-        ++ lib.optionals (cudaOlder "12.5") [ "$(_NVVM_BRANCH_)" ]
-        ++ lib.optionals (cudaAtLeast "12.5") [ "nvvm" ]
-      );
-      newNvvmDir = "\${!outputBin:?}/nvvm";
-    in
-    lib.optionalString finalAttrs.finalPackage.meta.available (
-      # From CUDA 13.0, NVVM is available as a separate library and not bundled in the NVCC redist.
-      lib.optionalString (cudaOlder "13.0") ''
-        nixLog "moving $PWD/nvvm to ''${!outputBin:?} and renaming lib64 to lib"
-        moveToOutput "nvvm" "''${!outputBin:?}"
-        mv --verbose --no-clobber "${newNvvmDir}/lib64" "${newNvvmDir}/lib"
-        # nvlink loads ../nvvm/lib64/libnvvm.so for device link-time optimization (-dlto).
-        ln -sv lib "${newNvvmDir}/lib64"
-      ''
-      # NVVM is unpacked and made top-level; we cannot make a symlink to it because build systems (like CMake)
-      # may take the target and do relative path operations to it.
-      + lib.optionalString (cudaAtLeast "13.0") ''
-        nixLog "copying ${libnvvm} to ${newNvvmDir} and fixing permissions"
-        cp -rv "${libnvvm}" "${newNvvmDir}"
-        chmod -Rv u+w "${newNvvmDir}"
-      ''
-      # Unconditional patching to remove the use of $(_TARGET_SIZE_) since we don't use lib64 in Nixpkgs
-      + ''
-        nixLog 'removing $(_TARGET_SIZE_) from nvcc.profile'
-        substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
-          --replace-fail \
-            '$(_TARGET_SIZE_)' \
-            ""
-      ''
-      # CUDA 13.0+ introduced
-      # SYSTEM_INCLUDES +=  "-isystem" "$(TOP)/$(_TARGET_DIR_)/include/cccl" $(_SPACE_)
-      # so we need to make sure to patch the reference to cccl.
-      + lib.optionalString (cudaAtLeast "13.0") ''
-        nixLog "patching nvcc.profile to include correct path to cccl"
-        substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
-          --replace-fail \
-            '$(TOP)/$(_TARGET_DIR_)/include/cccl' \
-            "${lib.getOutput "include" cccl}/include"
-      ''
-      # Unconditional patching to switch to the correct include paths.
-      # NOTE: _TARGET_DIR_ appears to be used for the target architecture, which is relevant for cross-compilation.
-      + ''
-        nixLog "patching nvcc.profile to use the correct include paths"
-        substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
-          --replace-fail \
-            '$(TOP)/$(_TARGET_DIR_)/include' \
-            "''${!outputInclude:?}/include"
-      ''
-      # Fixup the nvcc.profile to use the correct paths for NVVM.
-      # NOTE: In our replacement substitution, we use double quotes to allow for variable expansion.
-      # NOTE: We use a trailing slash only on the NVVM directory replacement to prevent partial matches.
-      + ''
-        nixLog "patching nvcc.profile to use the correct NVVM paths"
-        substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
-          --replace-fail \
-            '${oldNvvmDir}/' \
-            "${newNvvmDir}/"
-
-        nixLog "adding ${newNvvmDir} to nvcc.profile"
-        cat << EOF >> "''${!outputBin:?}/bin/nvcc.profile"
-
-        # Expose the split-out nvvm
-        LIBRARIES =+ \$(_SPACE_) "-L${newNvvmDir}/lib"
-        INCLUDES =+ \$(_SPACE_) "-I${newNvvmDir}/include"
-        EOF
-      ''
-      # Add the dependency on backendStdenv.cc to the nvcc.profile.
-      # NOTE: NVCC explodes in horrifying fashion if GCC is not on PATH -- it fails even before
-      # reading nvcc.profile!
-      + ''
-        nixLog "setting compiler-bindir to backendStdenv.cc in nvcc.profile"
-        cat << EOF >> "''${!outputBin:?}/bin/nvcc.profile"
-        # Fix a compatible backend compiler
-        compiler-bindir = ${backendStdenv.cc}/bin
-        EOF
-
-        nixLog "wrapping nvcc to add backendStdenv.cc to its PATH"
-        wrapProgramBinary \
-          "''${!outputBin:?}/bin/nvcc" \
-          --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
-      ''
-      # nvlink records its command line, including the library and NVVM directories in the Nix store, in the cubins it
-      # writes. See README.md.
-      # NOTE: The wrapper is copied rather than linked, so that cuda_nvcc doesn't refer to it.
-      + ''
-        nixLog "wrapping nvlink to remove references to the Nix store from the command line it records"
-        mv --verbose "''${!outputBin:?}/bin/nvlink" "''${!outputBin:?}/bin/.nvlink-wrapped"
-        install --mode=0755 "${finalAttrs.passthru.nvlinkWrapper}/bin/nvlink-wrapper" "''${!outputBin:?}/bin/nvlink"
-      ''
-      # Fix compatibility with glibc 2.42:
-      # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
-      # glibc 2.42's.
-      # Indeed, there they are declared with noexcept(true) which is not the case in cuda_nvcc.
-      # - In CUDA < 13.0, sinpi/cospi/rsqrt all lack exception specifiers.
-      # - In CUDA >= 13.0, NVIDIA fixed sinpi/cospi (using __NV_IEC_60559_FUNCS_EXCEPTION_SPECIFIER)
-      #   but rsqrt/rsqrtf still lack noexcept, so we only patch those.
-      #   As the CRT headers (including math_functions.h) moved to the cuda_crt package, the glibc
-      #   2.42 compatibility patch is applied there instead.
-      + lib.optionalString (cudaOlder "13.0" && lib.versionAtLeast glibc.version "2.42") ''
-        nixLog "Patching math_functions.h signatures to match glibc's ones"
-        substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.h" \
-          --replace-fail \
-            "sinpi(double x);" \
-            "sinpi(double x) noexcept (true);" \
-          --replace-fail \
-            "sinpif(float x);" \
-            "sinpif(float x) noexcept (true);" \
-          --replace-fail \
-            "cospi(double x);" \
-            "cospi(double x) noexcept (true);" \
-          --replace-fail \
-            "cospif(float x);" \
-            "cospif(float x) noexcept (true);" \
-          --replace-fail \
-            "rsqrt(double x);" \
-            "rsqrt(double x) noexcept (true);" \
-          --replace-fail \
-            "rsqrtf(float x);" \
-            "rsqrtf(float x) noexcept (true);"
-
-        # math_functions.hpp has the same functions wrapped in __func__() macros.
-        # These also need throw() annotations to match glibc 2.42's declarations.
-        nixLog "Patching math_functions.hpp signatures to match glibc's ones"
-        substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.hpp" \
-          --replace-fail \
-            "__func__(double rsqrt(const double a))" \
-            "__func__(double rsqrt(const double a) throw())" \
-          --replace-fail \
-            "__func__(double sinpi(double a))" \
-            "__func__(double sinpi(double a) throw())" \
-          --replace-fail \
-            "__func__(double cospi(double a))" \
-            "__func__(double cospi(double a) throw())" \
-          --replace-fail \
-            "__func__(float rsqrtf(const float a))" \
-            "__func__(float rsqrtf(const float a) throw())" \
-          --replace-fail \
-            "__func__(float sinpif(const float a))" \
-            "__func__(float sinpif(const float a) throw())" \
-          --replace-fail \
-            "__func__(float cospif(const float a))" \
-            "__func__(float cospif(const float a) throw())"
-      ''
-
-      # Fix clang CUDA compilation: host_defines.h redefines __noinline__ as
-      # __attribute__((noinline)), which conflicts with libstdc++ >=12 using
-      # __attribute__((__noinline__)) — the macro expands to
-      # __attribute__((__attribute__((noinline)))) which is invalid.
-      # Clang natively understands __noinline__ as an attribute so the macro
-      # is unnecessary. Skip it when clang is the compiler.
-      + lib.optionalString (cudaOlder "13.0") ''
-        nixLog "Patching host_defines.h to skip __noinline__ macro under clang"
-        substituteInPlace "''${!outputInclude:?}/include/crt/host_defines.h" \
-          --replace-fail \
-            '#if defined(__CUDACC__) || defined(__CUDA_ARCH__) || defined(__CUDA_LIBDEVICE__)' \
-            '#if (defined(__CUDACC__) || defined(__CUDA_ARCH__) || defined(__CUDA_LIBDEVICE__)) && !defined(__clang__)'
-      ''
-    );
+    # From CUDA 13.0, NVVM is available as a separate library and not bundled in the NVCC redist.
+    lib.optionalString (cudaOlder "13.0") ''
+      nixLog "moving $PWD/nvvm to ''${!outputBin:?} and renaming lib64 to lib"
+      moveToOutput "nvvm" "''${!outputBin:?}"
+      mv --verbose --no-clobber "''${!outputBin:?}/nvvm/lib64" "''${!outputBin:?}/nvvm/lib"
+      # nvlink loads ../nvvm/lib64/libnvvm.so for device link-time optimization (-dlto).
+      ln -sv lib "''${!outputBin:?}/nvvm/lib64"
+    ''
+    # NVVM is unpacked and made top-level; we cannot make a symlink to it because build systems (like CMake)
+    # may take the target and do relative path operations to it.
+    + lib.optionalString (cudaAtLeast "13.0") ''
+      nixLog "copying ${libnvvm} to ''${!outputBin:?}/nvvm and fixing permissions"
+      cp -rv "${libnvvm}" "''${!outputBin:?}/nvvm"
+      chmod -Rv u+w "''${!outputBin:?}/nvvm"
+    ''
+    # Add the dependency on backendStdenv.cc to the nvcc.profile.
+    # NOTE: NVCC explodes in horrifying fashion if GCC is not on PATH -- it fails even before
+    # reading nvcc.profile!
+    + ''
+      nixLog "wrapping nvcc to add backendStdenv.cc to its PATH"
+
+      wrapProgramBinary \
+        "''${!outputBin:?}/bin/nvcc" \
+        --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
+    ''
+    # nvlink records its command line, including the library and NVVM directories in the Nix store, in the cubins it
+    # writes. See README.md.
+    # NOTE: The wrapper is copied rather than linked, so that cuda_nvcc doesn't refer to it.
+    + ''
+      nixLog "wrapping nvlink to remove references to the Nix store from the command line it records"
+      mv --verbose "''${!outputBin:?}/bin/nvlink" "''${!outputBin:?}/bin/.nvlink-wrapped"
+      install --mode=0755 "${finalAttrs.passthru.nvlinkWrapper}/bin/nvlink-wrapper" "''${!outputBin:?}/bin/nvlink"
+    ''
+    # Write the nvcc.profile
+    # TODO(@connorbaker): Can this be modified to work with multiple-output NVVM?
+    # TODO(@connorbaker): Do any of these need to be set?
+    # - TOP
+    # - LD_LIBRARY_PATH
+    # NOTE: CICC_PATH and NVVMIR_LIBRARY_DIR must be set.
+    # NOTE: CICC_PATH, NVVMIR_LIBRARY_DIR, PATH, and compiler-bindir cannot be quoted since they are interpreted literally.
+    # NOTE: PATH is prepended to (+=), as in NVIDIA's nvcc.profile, so NVCC runs its own tools rather than any on the
+    # caller's PATH.
+    + ''
+      nixLog "writing ''${!outputBin:?}/bin/nvcc.profile"
+      cat << EOF > "''${!outputBin:?}/bin/nvcc.profile"
+      # Add NVCC's components
+      PATH      += ''${!outputBin:?}/bin:
+      INCLUDES  =+ \$(_SPACE_) "-I''${!outputInclude:?}/include"
+      LIBRARIES =+ \$(_SPACE_) "-L''${!outputLib:?}/lib"
+
+      # Set the directory NVCC will search for host compilers
+      compiler-bindir = ${lib.getBin backendStdenv.cc}/bin
+
+      # Add NVVM's components
+      CICC_PATH          = ''${!outputBin:?}/nvvm/bin
+      NVVMIR_LIBRARY_DIR = ''${!outputBin:?}/nvvm/libdevice
+      PATH               += ''${!outputBin:?}/nvvm/bin:
+      INCLUDES           =+ \$(_SPACE_) "-I''${!outputBin:?}/nvvm/include"
+      LIBRARIES          =+ \$(_SPACE_) "-L''${!outputBin:?}/nvvm/lib"
+    ''
+    # From CUDA 13.0, NVCC adds CCCL's headers as system includes.
+    + lib.optionalString (cudaAtLeast "13.0") ''
+
+      # Add CCCL's components
+      SYSTEM_INCLUDES =+ \$(_SPACE_) "-isystem" "${lib.getOutput "include" cccl}/include"
+    ''
+    + ''
+
+      # Additional flags, etc.
+      CUDAFE_FLAGS =+
+      PTXAS_FLAGS  =+
+      EOF
+    ''
+    # Fix compatibility with glibc 2.42:
+    # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
+    # glibc 2.42's.
+    # Indeed, there they are declared with noexcept(true) which is not the case in cuda_nvcc.
+    # - In CUDA < 13.0, sinpi/cospi/rsqrt all lack exception specifiers.
+    # - In CUDA >= 13.0, NVIDIA fixed sinpi/cospi (using __NV_IEC_60559_FUNCS_EXCEPTION_SPECIFIER)
+    #   but rsqrt/rsqrtf still lack noexcept, so we only patch those.
+    #   As the CRT headers (including math_functions.h) moved to the cuda_crt package, the glibc
+    #   2.42 compatibility patch is applied there instead.
+    + lib.optionalString (cudaOlder "13.0" && lib.versionAtLeast glibc.version "2.42") ''
+      nixLog "Patching math_functions.h signatures to match glibc's ones"
+      substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.h" \
+        --replace-fail \
+          "sinpi(double x);" \
+          "sinpi(double x) noexcept (true);" \
+        --replace-fail \
+          "sinpif(float x);" \
+          "sinpif(float x) noexcept (true);" \
+        --replace-fail \
+          "cospi(double x);" \
+          "cospi(double x) noexcept (true);" \
+        --replace-fail \
+          "cospif(float x);" \
+          "cospif(float x) noexcept (true);" \
+        --replace-fail \
+          "rsqrt(double x);" \
+          "rsqrt(double x) noexcept (true);" \
+        --replace-fail \
+          "rsqrtf(float x);" \
+          "rsqrtf(float x) noexcept (true);"
+
+      # math_functions.hpp has the same functions wrapped in __func__() macros.
+      # These also need throw() annotations to match glibc 2.42's declarations.
+      nixLog "Patching math_functions.hpp signatures to match glibc's ones"
+      substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.hpp" \
+        --replace-fail \
+          "__func__(double rsqrt(const double a))" \
+          "__func__(double rsqrt(const double a) throw())" \
+        --replace-fail \
+          "__func__(double sinpi(double a))" \
+          "__func__(double sinpi(double a) throw())" \
+        --replace-fail \
+          "__func__(double cospi(double a))" \
+          "__func__(double cospi(double a) throw())" \
+        --replace-fail \
+          "__func__(float rsqrtf(const float a))" \
+          "__func__(float rsqrtf(const float a) throw())" \
+        --replace-fail \
+          "__func__(float sinpif(const float a))" \
+          "__func__(float sinpif(const float a) throw())" \
+        --replace-fail \
+          "__func__(float cospif(const float a))" \
+          "__func__(float cospif(const float a) throw())"
+    ''
+
+    # Fix clang CUDA compilation: host_defines.h redefines __noinline__ as
+    # __attribute__((noinline)), which conflicts with libstdc++ >=12 using
+    # __attribute__((__noinline__)) — the macro expands to
+    # __attribute__((__attribute__((noinline)))) which is invalid.
+    # Clang natively understands __noinline__ as an attribute so the macro
+    # is unnecessary. Skip it when clang is the compiler.
+    + lib.optionalString (cudaOlder "13.0") ''
+      nixLog "Patching host_defines.h to skip __noinline__ macro under clang"
+      substituteInPlace "''${!outputInclude:?}/include/crt/host_defines.h" \
+        --replace-fail \
+          '#if defined(__CUDACC__) || defined(__CUDA_ARCH__) || defined(__CUDA_LIBDEVICE__)' \
+          '#if (defined(__CUDACC__) || defined(__CUDA_ARCH__) || defined(__CUDA_LIBDEVICE__)) && !defined(__clang__)'
+    '';
 
   brokenAssertions = [
     # TODO(@connorbaker): Build fails on x86 when using pkgsLLVM.
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
index 3af567253c96..dfba6d76713f 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
@@ -186,6 +186,15 @@ in
     checkNotes result
   '';
 
+  # nvcc runs its own tools rather than those of the same name earlier on the caller's PATH.
+  nvcc-own-tools = mkTest "nvcc-own-tools" ''
+    mkdir fake
+    printf '%s\n' '#!${backendStdenv.shell}' 'exit 42' > fake/cudafe++
+    chmod +x fake/cudafe++
+    PATH="$PWD/fake:$PATH" nvcc -arch="$arch" kernel.cu -o result
+    checkNotes result
+  '';
+
   # nvlink called directly, with each spelling of the output and options files.
   nvlink-output = mkTest "nvlink-output" ''
     nvcc -arch="$arch" -rdc=true -c caller.cu answer.cu
