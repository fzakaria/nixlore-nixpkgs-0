From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MiKTeX: Biber fails to run, missing libcrypt.so.1
Date: Mon, 26 Oct 2026 01:31:11 +0000
Message-ID: <579039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579039
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have biber installed via pkgs.miktex which is installed via home-manager.
When I try to run `biber` I get the following error:
```
/tmp/par-626c7565/cache-ca76922df53da5a0abac6e540f94b3547c023ec5/biber: error while loading shared libraries: libcrypt.so.1: cannot open shared object file: No such file or directory
```
I have not found anyone else experiencing this.

### Steps to reproduce

1. Install pkgs.miktex in some way (also affects `nix shell nixpkgs#miktex` or use the minimal reproducer
2. Run `biber`

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.miktex;
    };
}
```

### Expected behaviour

Biber works in the same way it does if you use `nix run nixpkgs#biber`

### Screenshots

_No response_

### Relevant log output

```console
/tmp/par-626c7565/cache-ca76922df53da5a0abac6e540f94b3547c023ec5/biber: error while loading shared libraries: libcrypt.so.1: cannot open shared object file: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10-zen1, NixOS, 26.11 (Zokor), 26.11.20261014.55bfb4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/j09c6s8p6jnf5sd0wvnfj96hivzixb3n-source`

### Notify maintainers


@qbisi 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/579039
