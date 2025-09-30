From: "Lite5h4dow" <Lite5h4dow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulumi: Pulumi fails to run: error in compiling Go
Date: Tue, 30 Sep 2025 10:05:07 +0000
Message-ID: <447436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447436
X-GitHub-Login: Lite5h4dow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Pulumi fails to run up and down operations in go. refresh seems to work.
After running up or down i see this:
```
Previewing update (dev):
     Type                 Name         Plan     Info
     pulumi:pulumi:Stack  traefik-dev           1 error; 2 warnings; 2 messages

Diagnostics:
  pulumi:pulumi:Stack (traefik-dev):
    warning: using pulumi-resource-gcp from $PATH at /home/lotus/.nix-profile/bin/pulumi-resource-gcp
    warning: using pulumi-resource-kubernetes from $PATH at /home/lotus/.nix-profile/bin/pulumi-resource-kubernetes
    error: error in compiling Go: unable to run `go build`: exit status 1

    # runtime/cgo
    cgo: C compiler "gcc" not found: exec: "gcc": executable file not found in $PATH
```
Seems libgcc is missing as a dependancy


### Steps to reproduce

run a go pulumi pipeline (any) that hasnt been precompiled WITHOUT libgcc or any other package that supplies gcc installed externally

pulumi up/dn will fail.

### Expected behaviour

pulumi up/dn will run

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lotus/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lotus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lotus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lotus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xv8x4qh51vslswg5shhxjzndvw0fql5w-lix-2.93.3/share`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/447436
