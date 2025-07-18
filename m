From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Fri, 18 Jul 2025 06:34:48 +0000
Message-ID: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

trying to compile cuda kernel, either directly or by using torch.compile (using torch-bin) fails.

### Steps to reproduce

$ nix-shell -p python312Packages.torch-bin
```
import torch

import triton
import triton.language as tl

torch.manual_seed(0)

@triton.jit
def kernel_230423_01(
    x_ptr,
    y_ptr,
    n,
    BLOCK_SIZE_N: tl.constexpr,
):
    idx = tl.program_id(0)
    offsets = idx * BLOCK_SIZE_N + tl.arange(0, BLOCK_SIZE_N)
    mask = offsets < n
    x = tl.load(x_ptr + offsets, mask=mask)
    tl.store(y_ptr + offsets, x, mask=mask)


def launch_kernel_230423_01():
    n = 1000
    BLOCK_SIZE_N = 128
    x = torch.randn((n, ), device='cuda')
    y = torch.zeros((n, ), device='cuda')
    grid = triton.cdiv(n, BLOCK_SIZE_N)

    kernel_230423_01[(grid, )](x, y, n, BLOCK_SIZE_N)
    assert torch.allclose(x, y)

launch_kernel_230423_01()
```
results in
```
Traceback (most recent call last):
  File "/home/dvyal/tmp/torch_debug/run_triton.py", line 32, in <module>
    launch_kernel_230423_01()
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/dvyal/tmp/torch_debug/run_triton.py", line 29, in launch_kernel_230423_01
    kernel_230423_01[(grid, )](x, y, n, BLOCK_SIZE_N)
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/runtime/jit.py", line 345, in <lambda>
    return lambda *args, **kwargs: self.run(grid=grid, warmup=False, *args, **kwargs)
                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/runtime/jit.py", line 607, in run
    device = driver.active.get_current_device()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/runtime/driver.py", line 23, in __getattr__
    self._initialize_obj()
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/runtime/driver.py", line 20, in _initialize_obj
    self._obj = self._init_fn()
                ^^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/runtime/driver.py", line 9, in _create_driver
    return actives[0]()
           ^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/driver.py", line 371, in __init__
    self.utils = CudaUtils()  # TODO: make static
                 ^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/driver.py", line 80, in __init__
    mod = compile_module_from_src(Path(os.path.join(dirname, "driver.c")).read_text(), "cuda_utils")
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/driver.py", line 57, in compile_module_from_src
    so = _build(name, src_path, tmpdir, library_dirs(), include_dir, libraries)
                                        ^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/driver.py", line 45, in library_dirs
    return [libdevice_dir, *libcuda_dirs()]
                            ^^^^^^^^^^^^^^
  File "/nix/store/apa1lz76da9f4awmplgfm64wgiviiw3s-python3.12-triton-3.1.0/lib/python3.12/site-packages/triton/backends/nvidia/driver.py", line 24, in libcuda_dirs
    libs = subprocess.check_output(["/sbin/ldconfig", "-p"]).decode()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 548, in run
    with Popen(*popenargs, **kwargs) as process:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/sbin/ldconfig'
```
### Expected behaviour

kernel should compile and run

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I believe, the problem is python scripts of python3Packages.triton-bin lack patching, in contrast to regular python3Packages.triton

### System metadata

% nix-shell -p nix-info --run "nix-info -m"                                                                                         ~/tmp/torch_debug
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250601.e70a03b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(dvyal): `""`
 - channels(root): `""`
 - channels(test): `""`
 - nixpkgs: `/opt/nixpkgs`

nixpkgs commit is: 650e572363c091045cdbc5b36b0f4c1f614d3058

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426296
