From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flood: fails to build on linux with pnpm-deps hash mismatch
Date: Mon, 21 Jul 2025 02:45:14 +0000
Message-ID: <427044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427044
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Current `pkgs.flood` fails to build on linux with:

```console
error: hash mismatch in fixed-output derivation '/nix/store/bbi3n1bhvhcnm3x3a5wjhzv2s7rl4a8j-flood-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-i1szy2JVKvq2rcL0l51vmsLano4l88s97EQPN9g4Qq4=
            got:    sha256-xoCRZUJkdR4X5hszM5gaOyWXLNCbzG5CzF+6OXGEy1k=
```

Believe this hash got bumped in https://github.com/NixOS/nixpkgs/commit/63e999bff1f1b61e29b78a4bf2fd742a9a9d70f5.

### Steps to reproduce

`nix build github:NixOS/nixpkgs/63e999bff1f1b61e29b78a4bf2fd742a9a9d70f5#flood` on linux and observe the error.

On Darwin, the build for the pnpm deps works, but fails in the prune phase. That makes me assume the pnpm hash is dependent on the OS generating it and it needs to be bumped in Linux for the build to work there.

### Expected behaviour

Should build without error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Believe the faulty hash was added in https://github.com/NixOS/nixpkgs/pull/426604.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/asf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/asf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/asf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/asf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/46y07b55mx7klhqw9sryjyz7jmc33z3i-lix-2.93.2/share`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@xanderio (originator of the patch) @thiagokokada @winter @ners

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427044
