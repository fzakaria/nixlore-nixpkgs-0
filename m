From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Wed, 01 Apr 2026 08:27:21 +0000
Message-ID: <426296.c4168411005@nixpkgs.nixlore.dev>
In-Reply-To: <426296@nixpkgs.nixlore.dev>
References: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296#issuecomment-4168411005
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put `nixpkgs.url = "github:GaetanLepage/nixpkgs/triton-bin";` in my `flake.nix`, but I still get the error. What should I do?

I'm using ComfyUI, having followed the [manual instructions](https://github.com/comfy-org/ComfyUI?tab=readme-ov-file#manual-install-windows-linux) with this in my configuration:
```nix
environment.systemPackages = [  
pkgs.uv
]

programs.nix-ld = {
enable = true;
libraries = [ config.boot.kernelPackages.nvidia_x11 ]; 
}

  hardware = {
    graphics.enable = true;
    nvidia = {
      nvidiaSettings = true;
      open = true;
    };
  };
```
I got the follow error output running Comfyui with `uv run python main.py`:
```
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         pass_fds, cwd, env,
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     ...<5 lines>...
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         gid, gids, uid, umask,
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         start_new_session, process_group)
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/.local/share/uv/python/cpython-3.13.7-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 1972, in _execute_child
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     raise child_exception_type(errno_num, err_msg, err_filename)
W0401 04:21:52.072000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1] FileNotFoundError: [Errno 2] No such file or directory: '/sbin/ldconfig'
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1] Encountered an exception in identify_mutated_tensors, assuming every input is mutated
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1] Traceback (most recent call last):
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py", line 994, in identify_mutated_tensors
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     ttir_module, ordered_tensor_names = generate_ttir(
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                                         ~~~~~~~~~~~~~^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]         kernel, kwargs, tma_descriptor_metadata
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     )
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     ^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py", line 277, in generate_ttir
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     target = triton.runtime.driver.active.get_current_target()
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 28, in active
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     self._active = self.default
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                    ^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 22, in default
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     self._default = _create_driver()
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                     ~~~~~~~~~~~~~~^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/runtime/driver.py", line 10, in _create_driver
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     return active_drivers[0]()
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]            ~~~~~~~~~~~~~~~~~^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 720, in __init__
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     self.utils = CudaUtils()  # TODO: make static
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                  ~~~~~~~~~^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 65, in __init__
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     library_dirs=library_dirs(),
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                  ~~~~~~~~~~~~^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 46, in library_dirs
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     return [libdevice_dir, *libcuda_dirs()]
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                             ~~~~~~~~~~~~^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/Assets/ComfyUI/.venv/lib/python3.13/site-packages/triton/backends/nvidia/driver.py", line 25, in libcuda_dirs
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     libs = subprocess.check_output(["/sbin/ldconfig", "-p"]).decode(errors="ignore")
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/.local/share/uv/python/cpython-3.13.7-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 472, in check_output
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]            ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                **kwargs).stdout
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                ^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/.local/share/uv/python/cpython-3.13.7-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 554, in run
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     with Popen(*popenargs, **kwargs) as process:
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]          ~~~~~^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/.local/share/uv/python/cpython-3.13.7-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 1039, in __init__
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     self._execute_child(args, executable, preexec_fn, close_fds,
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         pass_fds, cwd, env,
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     ...<5 lines>...
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         gid, gids, uid, umask,
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         start_new_session, process_group)
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]   File "/home/user/.local/share/uv/python/cpython-3.13.7-linux-x86_64-gnu/lib/python3.13/subprocess.py", line 1972, in _execute_child
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1]     raise child_exception_type(errno_num, err_msg, err_filename)
W0401 04:21:52.076000 4700 .venv/lib/python3.13/site-packages/torch/_higher_order_ops/triton_kernel_wrap.py:1026] [1/0_1] FileNotFoundError: [Errno 2] No such file or directory: '/sbin/ldconfig'
```
