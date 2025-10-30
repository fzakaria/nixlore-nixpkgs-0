From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] check-meta: custom remediation messages
Date: Thu, 30 Oct 2025 05:05:25 +0000
Message-ID: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Allows packages to define `meta.problems` ahead of a complete [RFC 127 "Problems"](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md) implementation (https://github.com/NixOS/nixpkgs/pull/177272). Uses `meta.problems` to customize remediation messages for `broken` and `unsupported` packages. Migrates `cudaPackages` assertions to `meta.problems`.

Cf. discussion in https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3457634818 and https://github.com/NixOS/nixpkgs/pull/456510#issuecomment-3459209460. The TLDR is that it's highly undesirable to revert the changes from CUDA 13 PR, and, in fact, a high time to rip the band aid off on the local/unsafe `cudaSupport`. Ripping it off while displaying the `NIXPKGS_ALLOW_BROKEN` message would be an absolute disaster for SEO and documentation, as in totally and hopelessly ruinous. The sought compromise is to rip off, but to add the possible minimum extra data to `meta` to make guiding the user possible.

Example:
```console
$ # BEFORE:
$ nix-instantiate --arg config '{allowUnfree = true;}' -A python3Packages.torchWithCuda '<nixpkgs>'
...
       error: Package ‘cuda12.8-cuda_cccl-12.8.90’ in /nix/store/hdccjmai76wac9xh25xciw6wmg24qkdk-source/pkgs/development/cuda-modules/packages/cuda_cccl.nix:27 is marked as broken, refusing to evaluate.
...
       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1
...
$ # AFTER:
$ nix-instantiate --arg config '{allowUnfree = true;}' -A python3Packages.torchWithCuda
...
       error: Package ‘cuda12.8-cuda_cccl-12.8.90’ in /home/else/s/nixpkgses/broken-why/pkgs/development/cuda-modules/packages/cuda_cccl.nix:27 is not available on the requested hostPlatform:
...
       Known problems:

       CUDA without global `config.cudaSupport` is unsafe and unsupported.
       Cf. NixOS 25.11 Release Notes.

       a) Use `import <nixpkgs> { config.cudaSupport = true; }`.
       b) For `nixos-rebuild`, set
         { nixpkgs.config.cudaSupport = true; }
       in `configuration.nix`.
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { cudaSupport = true; }
       to ~/.config/nixpkgs/config.nix.

```
- Evaluated on platform:
  - [x] x86_64-linux
- Nixpkgs Release Notes
  - Not applicable (meant to stay private not a complete RFC127 implementation)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

CC @NixOS/nixpkgs-core because `check-meta.nix` and trying to sneak in a relatively ad hoc fix into the release.
CC @piegamesde because RFC 127.
CC @ConnorBaker.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456908
base-commit: 3701c6fea2ab016795d22a4e178c677fa5a71b0d
