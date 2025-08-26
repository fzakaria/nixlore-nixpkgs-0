From: "avivbintangaringga" <avivbintangaringga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-pyliblo3
Date: Tue, 26 Aug 2025 10:24:28 +0000
Message-ID: <437077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437077
X-GitHub-Login: avivbintangaringga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just doing `nix flake update` on the latest nixos-unstable branch.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/581nsx4dcmss39wknqcp60hbzwz98mlx-python3.13-pyliblo3-0.16.3.drv' failed with exit code 1;
       last 25 log lines:
       >     ~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions
       >     self._build_extensions_serial()
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial
       >     self.build_extension(ext)
       >     ~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_ext.py", line 261, in build_extension
       >     _build_ext.build_extension(self, ext)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Distutils/build_ext.py", line 131, in build_extension
       >     new_ext = cythonize(
       >               ~~~~~~~~~^
       >         ext,force=self.force, quiet=self.verbose == 0, **options
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )[0]
       >     ^
       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
       >     cythonize_one(*args)
       >     ~~~~~~~~~~~~~^^^^^^^
       >   File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1298, in cythonize_one
       >     raise CompileError(None, pyx_file)
       > Cython.Compiler.Errors.CompileError: pyliblo3/_liblo.pyx
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/581nsx4dcmss39wknqcp60hbzwz98mlx-python3.13-pyliblo3-0.16.3.drv
error: 1 dependencies of derivation '/nix/store/7hqf5ixvbvpr6b2s2dj0n65m7blcyqgs-carla-2.5.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xsiby5mkccmqrmknzsraj8fsyaipfy3h-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wmjs5r4mhp12rdswfmv020hnznq5sx3h-nixos-system-inferno-25.11.20250825.3b9f00d.drv' failed to build
error:
       … while calling the 'head' builtin
         at /nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source/lib/attrsets.nix:1544:13:
         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1544|             head values
             |             ^
         1545|           else

       … while evaluating the attribute 'value'
         at /nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: 1 dependencies of derivation '/nix/store/22r7vzh55pn3jjxbrph1a0glhszrpim8-references.nix.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/r7fx/dotnix#nixosConfigurations."inferno".config.system.build.toplevel' --no-link' returned non-zero exit status 100.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437077
