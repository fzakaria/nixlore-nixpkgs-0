From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ns-3: propagated pythonEnv prevents devShells custom Python envs from working properly
Date: Mon, 30 Nov 2026 21:17:04 +0000
Message-ID: <595801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595801
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

The `ns-3` derivation passes through a python environment that will take priority on custom python environments one would want to define in a nix shell. Thus preventing someone from having a nix shell for running `ns-3` simulations and then running some python scripts with for example `matplotlib` to plot results.

### Steps to reproduce

Create a simple dev shell
```nix
{
  # Packages to make available
  ns-3,
  python3,
  # Nix shell utils
  mkShell,
}:

let
  pythonEnv = python3.withPackages (
    ps: with ps; [
      matplotlib
    ]
  );
in
mkShell {
  packages = [
    ns-3
    pythonEnv
  ];
}
```
The python environment in this shell will not work, you can test this by running the following:
```bash
python -c 'import matplotlib'
```
If we see which python is in the PATH:
```bash
$ whereis python
python: /nix/store/rdfxjrng4gxv5wib6hjb7bfdba98ff8d-python3-3.13.18-env/bin/python /nix/store/5wdikzryaxn64lnywgqg4ihbnxqf21dg-python3-3.13.18-env/bin/python
$ ls /nix/store/rdfxjrng4gxv5wib6hjb7bfdba98ff8d-python3-3.13.18-env/lib/python3.13/site-packages/
pybindgen/                  __pycache__/                pygccxml-3.0.2.dist-info/
pybindgen-0.22.1.dist-info/ pygccxml/ 
$ ls /nix/store/5wdikzryaxn64lnywgqg4ihbnxqf21dg-python3-3.13.18-env/lib/python3.13/site-packages/
... matplotlib ...
```
So only the ns-3 pythonEnv defined in https://github.com/NixOS/nixpkgs/blob/39e19cb351ba62adf092df08515b8817bfa6bd33/pkgs/by-name/ns/ns-3/package.nix#L50 is accessed by python by default, the envs are not merged.

This is possibly due to <https://github.com/NixOS/nixpkgs/blob/068c8f24748f5cc17d43377d3c05c03c488a229b/pkgs/by-name/ns/ns-3/package.nix#L115> or <https://github.com/NixOS/nixpkgs/blob/e669e87379dcfea6037d7a4fa02f6fd46b23f554/pkgs/by-name/ns/ns-3/package.nix#L138>. Even when disabling `pythonSupport` in the derivation's args we still end up with this polluted python env.

### Minimal reproducer
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      nixpkgs,
      ...
    }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          # Use the shell.nix defined above
          default = pkgs.callPackage ./shell.nix { };
        }
      ); # END Dev Shells
    };
}
```
### Expected behaviour

I expected the python environments to merge or for my custom environment to take priority

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.05 (Yarara), 26.05.20261108.ac588ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hugo-nix/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hugo-nix/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hugo-nix/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hugo-nix/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/win83l5b2cbhm0mrr3q5lbw6av320f2p-lix-2.95.4/share`
 - nixpkgs: `/nix/store/7sa2x9c9566lfxkaxs36n3z4yayl5cy4-source`

### Notify maintainers

@rgrunbla @teto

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595801
