From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Wed, 17 Sep 2025 11:57:08 +0000
Message-ID: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running a pod with a named network, e.g. podman, it raises the following error:

`Error: netavark: iptables: No such file or directory (os error 2)`

### Steps to reproduce

```bash
podman run --network podman --rm hello-world
Error: netavark: iptables: No such file or directory (os error 2)
```

### Expected behaviour

Not an error when runnig the command

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

After doing some investigation, I noticed that the PR NixOS/nixpkgs#365847 might be the root cause, as the error says that not being able to find `iptables` which was removed. Also I created a flake that uses a commit previous to that one: 

```nix
{
  inputs = {
    utils.url = "github:numtide/flake-utils";
    podman.url = "github:NixOS/nixpkgs/b37c9c5bee1998b45dc1bee40b901aa0ff25f578";
  };
  outputs = { self, nixpkgs, utils, ... } @ inputs: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
      pman = inputs.podman.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        buildInputs = [
          pman.podman
        ];
      };
    }
  );
}
```

and when I run the same command I get no errors:

```bash
podman run --network podman --rm hello-world

Hello from Docker!
....
```

### System metadata

I can see the same behavior on my devbox (vm) and on my homelab

devbox output:
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`
```

homelab output:
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`
```

### Notify maintainers

@saschagrunert @vdemeester @DSeeLP @SuperSandro2000 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/443714
