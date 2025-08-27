From: "neosr-project" <neosr-project@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Wed, 27 Aug 2025 09:13:04 +0000
Message-ID: <426296.c3227419674@nixpkgs.nixlore.dev>
In-Reply-To: <426296@nixpkgs.nixlore.dev>
References: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296#issuecomment-3227419674
X-GitHub-Login: neosr-project
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but using `uv` on NixOS (unstable). Everything works, except for Triton (and, therefore, `torch.compile()`). This is *very* important for any user developing machine learning projects ("AI"), I'd be grateful if any nix contributor could look into it 🙏

I have tried manually creating a symlink on `/sbin/ldconfig` (I know, not a great solution), however the same error happens:
```nix
    system.activationScripts.ldconfig = ''
      mkdir -p /sbin
      ln -sf ${pkgs.glibc.bin}/bin/ldconfig /sbin/ldconfig
    '';
```
Here is my setup to reproduce. System flake:
```nix
{
...
              environment.variables = {
                LD_PRELOAD = "/run/opengl-driver/lib/libcuda.so";
                CUDA_PATH = "${pkgs.cudaPackages.cudatoolkit}";
              };
              environment.systemPackages = [ pkgs.uv ];
              programs.nix-ld = {
                enable = true;
                libraries = [ pkgs.uv ];
...
}
```
pyproject.toml:
```toml
dependencies = [
    "torch>=2.8",
    "torchvision>=0.23",
    "triton>=3.4.0; sys_platform == 'linux'",
]
[tool.uv.sources]
torch = { index = "pytorch" }
torchvision = { index = "pytorch" }

[[tool.uv.index]]
name = "pytorch"
url = "https://download.pytorch.org/whl/cu129"
explicit = true
```
Running the triton kernel @akamaus posted on OP leads to:
```
/sbin/ldconfig: Can't open cache file /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/etc/ld.so.cache
: No such file or directory
Traceback (most recent call last):
  File "/home/anon/code/triton_kernel.py", line 32, in <module>
    launch_kernel_230423_01()
    ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/home/anon/code/triton_kernel.py", line 29, in launch_kernel_230423_01
    kernel_230423_01[(grid, )](x, y, n, BLOCK_SIZE_N)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/runtime/jit.py", line 390, in <lambda>
    return lambda *args, **kwargs: self.run(grid=grid, warmup=False, *args, **kwargs)
                                   ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/runtime/jit.py", line 551, in run
    device = driver.active.get_current_device()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 30, in __getattr__
    return getattr(self._initialize_obj(), name)
                   ~~~~~~~~~~~~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 26, in _initialize_obj
    self._obj = self._init_fn()
                ~~~~~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 12, in _create_driver
    return active_drivers[0]()
           ~~~~~~~~~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 715, in __init__
    self.utils = CudaUtils()  # TODO: make static
                 ~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 65, in __init__
    library_dirs=library_dirs(),
                 ~~~~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 46, in library_dirs
    return [libdevice_dir, *libcuda_dirs()]
                            ~~~~~~~~~~~~^^
  File "/home/anon/code/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 25, in libcuda_dirs
    libs = subprocess.check_output(["/sbin/ldconfig", "-p"]).decode()
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/anon/.local/share/uv/python/cpython-3.13-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/home/anon/.local/share/uv/python/cpython-3.13-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/sbin/ldconfig', '-p']' returned non-zero exit status 1.
```
