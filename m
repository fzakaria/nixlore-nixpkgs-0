From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.conda: conda 26.5.0 release changed release hash
Date: Sun, 27 Sep 2026 16:16:38 +0000
Message-ID: <567545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567545
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When trying to fetch `python313Packages.conda`, the fetch fails with a hash mismatch.

```
conda> structuredAttrs is enabled
conda> trying https://github.com/conda/conda/archive/refs/tags/26.5.0.tar.gz
conda>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
conda>                                  Dload  Upload  Total   Spent   Left   Speed
conda>   0      0   0      0   0      0      0      0                              0
conda> 100 24.62M 100 24.62M   0      0  3.27M      0   00:07   00:07          3.29M
conda> unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/m9xvpnqwimnzynnqcxvjfv6arwjqwwaq-conda-26.5.0.drv':
           likely URL: (unknown)
            specified: sha256-x6p9CaityAO8NYiKLGUbu3Lk5C/mVmMmdqP4OpfSkNs=
                  got: sha256-E9uv9ugqkA9tpHHomtwwo5t0nHKi0d3dANpuqpfK8eQ=
        expected path: /nix/store/klzp6j6n2dz10kk8lwx6i3cvy9gsiz0k-conda-26.5.0
             got path: /nix/store/7vl5cvdcf2gqgas21zskj2bk48h6r2jv-conda-26.5.0
error: 1 dependencies of derivation '/nix/store/j9683wlah50lvpfa6v966pci9pkc4zgs-python3.13-conda-26.5.0.drv' failed to build
```

### Steps to reproduce

The mismatch can be reproduced with the following shell (shown here as a nix flake):
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { nixpkgs, ... }:
    {
      devShells.x86_64-linux =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              # python3Packages.conda
              python313Packages.conda
            ];
          };
        };
    };
}
```

Occured on commit `5e2305d577ca00acbba631b05cb1094d172b29f3` of `nixpkgs` for `nixos-26.05`.

### Expected behaviour

The hashes should be the same.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.20260730.21ea275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hugo-nix/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hugo-nix/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hugo-nix/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hugo-nix/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3b1pl31ck5kmmv23n5ms90qz4i8s1djh-lix-2.95.2/share`
 - nixpkgs: `/nix/store/vkc268ndpcmqzqa1lxijdd5x16mqwani-source`

### Notify maintainers

@jluttine 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567545
