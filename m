From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Fri, 29 Aug 2025 02:04:46 +0000
Message-ID: <438056.c3235469477@nixpkgs.nixlore.dev>
In-Reply-To: <438056@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#issuecomment-3235469477
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438056 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `ef7e399a976efd2c531e1659a0c124b820bb5eae`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)

  :white_check_mark: 4 packages built:

- python312Packages.flashinfer
- python312Packages.flashinfer.dist
- python313Packages.flashinfer
- python313Packages.flashinfer.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    cmd_obj.run()
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
  File "<string>", line 280, in run
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 96, in run
    _build_ext.run(self)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 368, in run
    self.build_extensions()
  File "<string>", line 254, in build_extensions
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cmake', '--build', '.', '-j=16', '--target=_moe_C', '--target=_vllm_fa2_C', '--target=_vllm_fa3_C', '--target=_flashmla_C', '--target=cumem_allocator', '--target=_C']' returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
