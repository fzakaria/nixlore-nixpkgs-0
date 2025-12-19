From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.libnvvm: broken - but existits in nvcc
Date: Fri, 19 Dec 2025 16:22:25 +0000
Message-ID: <472439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472439
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am using numba + cuda in my environment and so far it worked, but today I got an error that libnvvm.so is missing. I searched for it a bit and found the dedicated package `cudaPackages.libnvvm`. When I tried to use it, I got informed that it is broken in x86_64-linux. This is happening when using the default cudaPackages, but in `cudaPackages_13` it is not marked as broken anymore. I would also switch to 13, if I wasn't using a Titan X, which isn't supported by 13 anymore...

Nevertheless, I looked in nixpkgs around, and found out that `cuda_nvcc` is also using `libnvvm` under the hood and tried my luck there, and seems like I was lucky. The package provides a `nvvm` folder with the needed lib files!

I was wondering, why the libnvvm package was marked broken, meanwhile, the `cuda_nvcc` package is using it to be built...

### Steps to reproduce

`nix shell nixpkgs#cudaPackages.libnvvm`:
```shell
error:
       … in the condition of the assert statement
         at «github:NixOS/nixpkgs/c6f52eb»/lib/customisation.nix:430:9:
          429|       drvPath =
          430|         assert condition;
             |         ^
          431|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at «github:NixOS/nixpkgs/c6f52eb»/pkgs/stdenv/generic/check-meta.nix:751:9:
          750|         # or, alternatively, just output a warning message.
          751|         handled = (
             |         ^
          752|           if valid == "yes" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘cuda12.8-libnvvm-0-unsupported’ in /nix/store/6b5pbvj10jzpvj7vvn9ksp4z5m3rha36-source/pkgs/development/cuda-modules/packages/libnvvm.nix:19 has an unfree license (‘CUDA EULA’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "libnvvm"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Expected behaviour

Should be executed without the `badPlatform` error, since it also worked in nvcc...

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.14.0) 2.32.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`

### Notify maintainers

@NixOS/cuda-maintainers 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472439
