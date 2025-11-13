From: "chitoroagad" <chitoroagad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.hipblaslt
Date: Thu, 13 Nov 2025 18:37:15 +0000
Message-ID: <461330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461330
X-GitHub-Login: chitoroagad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

try to build hipblaslt:

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312895702

### Relevant log output
```console
logs are too long to fit in the text box, so look at:

https://hydra.nixos.org/build/312895702/log

Generating assembly kernels      43231/ 196454
Generating assembly kernels      45196/ 196454
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SNubd5eVberXMKA07yQKDtLd1QlFwhicNlTLoSD1-3e4=.o
Traceback (most recent call last):
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV0S7UOVVbymASAGJfkYYIJ-CdlTJFWcHIp0qikrLbmAs=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8HS_BH_Bias_SHB_HA_S_SAB_SCD_SHYM0mzbuw7ScvLFkaPxrFVre3dSebphSaGLnHTeadCM=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA2jB9oMa8c9ODvECDaVQGxeuIuTkb6yC9yZ3oqv2OQoQ=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAV29bqIqTlLBkDyrIpKUL88oolJnjl7KzEL2AxqmLynFE=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVKKespevACAfEswnrMALnbXWvaQSMmIWWKDVcAzutBNQ=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Ailk_Bjlk_F8BS_BH_Bias_SHB_HA_S_SAB_SCD_SAVhChb0bdZ9y4YMXOuo2DB0G4O1j0YyZo-JiMMXtxcWqU=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 48, in _invoke
    out = check_output(args, stderr=STDOUT)
Traceback (most recent call last):
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++', '-x', 'assembler', '--target=amdgcn-amd-amdhsa', '', '-mcode-object-version=4', '-c', '-mcpu=gfx1201', '-mno-wavefrontsize64', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.s', '-o', '/build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.o']' returned non-zero exit status 1.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 244, in writeAndAssembleKernel
    assembler(isaToGfx(result.isa), result.wavefrontSize, str(path), str(path.with_suffix(".o")))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 180, in __call__
    return _invoke(args, "Assembling assembly source code into object file (.s -> .o)")
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py", line 50, in _invoke
    raise RuntimeError(
    ...<2 lines>...
    )
RuntimeError: Error with Assembling assembly source code into object file (.s -> .o): b'clang -cc1as: fatal error: error in backend: IO failure on output stream: No space left on device\nPLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.\nStack dump:\n0.\tProgram arguments: /nix/store/a85czc0f170dakyhlmrhdhlscmik7a7x-hipClang/bin/clang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.o\n'
Failed command: /nix/store/12rgcrhgim6jm673vpcc6gv2kk1l4k5a-clr-6.4.3/bin/amdclang++ -x assembler --target=amdgcn-amd-amdhsa  -mcode-object-version=4 -c -mcpu=gfx1201 -mno-wavefrontsize64 /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.s -o /build/source/projects/hipblaslt/build/Tensile/build_tmp/TENSILE/assembly/Cijk_Alik_Bljk_F8B8S_BH_Bias_SHB_HA_S_SAB_SCD_SA9vJwcAXqJTbeBgZ79uinu4fWpBro30Ql1jqJ_s6ck0Q=.o
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Traceback (most recent call last):
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
multiprocessing.pool.RemoteTraceback: 
"""
Traceback (most recent call last):
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ~~~~^^^^^^^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/pool.py", line 48, in mapstar
    return list(map(*args))
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 102, in worker_function
    return function(args)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 146, in processAndAssembleKernelTCL
    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 241, in writeAndAssembleKernel
    f.write(result.src)
    ~~~~~~~^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
"""

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/__main__.py", line 4, in <module>
    run()
    ~~~^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 795, in run
    numKernels = writeSolutionsAndKernelsTCL(
        outputPath,
    ...<7 lines>...
        compress=arguments["UseCompression"],
    )
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py", line 444, in writeSolutionsAndKernelsTCL
    results = ParallelMap2(
        processKernelFn,
    ...<3 lines>...
        return_as="list"
    )
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 236, in ParallelMap2
    return list(imap_with_progress(pool, worker, objects, objLen, message, chunksize))
                ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 149, in imap_with_progress
    for _, result in progress_logger(pool.imap(func, iterable, chunksize=chunksize), total, message):
                     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/projects/hipblaslt/tensilelite/Tensile/Common/Parallel.py", line 132, in progress_logger
    for idx, item in enumerate(iterable):
                     ~~~~~~~~~^^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/pool.py", line 423, in <genexpr>
    return (item for chunk in result for item in chunk)
                              ^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/pool.py", line 873, in next
    raise value
OSError: [Errno 28] No space left on device
[85/224] Building CXX object CMakeFiles/hipblaslt.dir/library/src/amd_detail/rocblaslt/src/tensile_host.cpp.o
Job completed: /build/tensile_host-gfx1101-821442.o
```
### Additional context

Looks like system out of memory is causing the build failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251108.f6b44b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cq5yypfzbfxmnch6cfiayc545ib58q8b-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461330
