From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.flash-attn (with CUDA)
Date: Thu, 09 Apr 2026 12:55:51 +0000
Message-ID: <508320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508320
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```nix
# shell.nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/tarball/master") {
  config.allowUnfree = true;
  config.cudaSupport = true;
} }:
pkgs.mkShellNoCC {
  packages = with pkgs; [
    (python3.withPackages (ps: [ ps.flash-attn ]))
  ];
}
```
`$ nix-shell`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
RuntimeError: The current installed version of g++ (15.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (>=6.0.0, <15.0).

ERROR Backend subprocess exited when trying to invoke build_wheel
error: Cannot build '/nix/store/0rnnwjzps795p3rk0613631i843x9y4s-python3.13-flash-attention-2.8.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/80d8w0m3cyqlv73bj4zp7h62aq13nkqi-python3.13-flash-attention-2.8.2-dist
         /nix/store/va0w2g0l4zywwq3sh5w8smx6vc3ip87w-python3.13-flash-attention-2.8.2
       Last 25 log lines:
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
       >     self.distribution.run_command(command)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py", line 1107, in run_command
       >     super().run_command(command)
       >     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
       >     cmd_obj.run()
       >     ~~~~~~~~~~~^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py", line 97, in run
       >     _build_ext.run(self)
       >     ~~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 368, in run
       >     self.build_extensions()
       >     ~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/89gpq4z0jr0a8x5j8kzjwx8sl0jgjkwr-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 716, in build_extensions
       >     _check_cuda_version(compiler_name, compiler_version)
       >     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/89gpq4z0jr0a8x5j8kzjwx8sl0jgjkwr-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 574, in _check_cuda_version
       >     raise RuntimeError(
       >     ...<3 lines>...
       >     )
       > RuntimeError: The current installed version of g++ (15.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (>=6.0.0, <15.0).
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/0rnnwjzps795p3rk0613631i843x9y4s-python3.13-flash-attention-2.8.2.drv
error: Cannot build '/nix/store/2jfg3fmiykr07pqakwxybp4k8yginha8-python3-3.13.12-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8qm9zr82ic6yi4llkp614h8v6if1a8bk-python3-3.13.12-env
```
### Additional context

This seems related: #504339 (@GaetanLepage ?)

Also, Hydra doesn't work?

https://github.com/user-attachments/assets/8c2924ce-5073-4cfb-8cd9-fd08583718f8

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251130.871b9fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qzm4sksyx1q1g872xxkr1160hhqlk9nm-source`

### Notify maintainers

@jherland

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508320
