From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/userborn: static users fails on cross compilation
Date: Sat, 25 Jul 2026 03:45:47 +0000
Message-ID: <545478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545478
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`services.userborn.static = true` causes userborn to build a `static-userborn` derivation, from which the contents of $out are placed into `/etc` at build time. When cross compiling, the module attempts to run the `static-userborn` derivation (which executes the userborn package built for the `hostPlatform` architecture), which fails on the `buildPlatform` architecture.

### Steps to reproduce

Here's a flake with a reproduction:

```nix
{
  description = "userborn.static cross-compilation repro";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      buildSystem = "x86_64-linux";

      nixos = nixpkgs.lib.nixosSystem {
        modules = [
          {
            nixpkgs.buildPlatform = buildSystem;
            nixpkgs.hostPlatform = "aarch64-linux";

            system.switch.enable = false;

            services.userborn.enable = true;
            services.userborn.static = true;

            system.stateVersion = "26.05";
          }
        ];
      };
    in
    {
      packages.${buildSystem}.default =
        nixpkgs.legacyPackages.${buildSystem}.runCommand "userborn-static-repro" { }
          ''
            cp ${nixos.config.environment.etc."passwd".source} $out
          '';
    };
}
```

Disclosure for the automation policy: I had an llm write the flake

Running `nix build .` (without binfmt emulation enabled) will cause an error like:

```
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: /nix/store/2l5swnmc0vl3dy4vrd4anf74r8k333jf-userborn-aarch64-unknown-linux-gnu-1.0.0/bin/userborn: cannot execute binary file: Exec format error
```

### Expected behaviour

Expected behavior is that evaluation succeeds and the userborn package being ran to generate the static files is compiled targeting `hostPlatform`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260723.cd8b028`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/my9v329hddljn2bq8psrjm32hmvgkhrc-source`

### Notify maintainers

@nikstur
@valpackett 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545478
