From: "ctstk" <ctstk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetuml: crash on startup
Date: Wed, 14 Oct 2026 09:47:58 +0000
Message-ID: <573956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573956
X-GitHub-Login: ctstk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Trying to launch JetUML does not succeed.

### Steps to reproduce

1. Use `nix shell nixpkgs#jetuml` to enter an environment with JetUML installed
2. Launch `jetuml` from the command line

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3";
  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.jetuml;
    };
}
```

```
> nix run .
Error: LinkageError occurred while loading main class org.jetuml.JetUML
	java.lang.UnsupportedClassVersionError: org/jetuml/JetUML has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 65.0
```

### Expected behaviour

JetUML should launch

### Screenshots

_No response_

### Relevant log output

```console
Error: LinkageError occurred while loading main class org.jetuml.JetUML
	java.lang.UnsupportedClassVersionError: org/jetuml/JetUML has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 65.0
```

### Additional context

Manifested after a flake update on the system flake, used to be at nixpkgs rev `b1b875982b17dabde9b4a37f3e229e74913e6db3`.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261008.8edc0c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/axolotl/.config/nix/nix.conf:/nix/store/am9c1v1f5j82zqyq6y6whrp7flbs1jz5-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/axolotl/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/axolotl/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/axolotl/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/99bz81mj01nvkzny8g1y2sfa8jv1igg1-lix-2.96.0-pre-20260408_bc9fb560ac2d/share`
 - nixpkgs: `/nix/store/cdqajhw7dpw5ddff4g8mxf1i69v0g93d-source`

### Notify maintainers

@felissedano 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573956
