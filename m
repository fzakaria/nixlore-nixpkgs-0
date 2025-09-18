From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: dry-build fails listing possible downloads, while build & switch works
Date: Thu, 18 Sep 2025 22:53:21 +0000
Message-ID: <444156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444156
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm using `nixos-rebuild-ng` on my local machine to build and update the remote server, using a flake setup. For that, I use `--target-host` and `--build-host`, with both being equal.
`build` and `switch` works totally fine -- what fails is `dry-build`

My command is:
```
nixos-rebuild-ng --target-host nix@nix --build-host nix@nix --use-substitutes --print-build-logs --no-reexec --sudo <cmd> --flake .#nix
```
 with `<cmd>` being replaced by `switch`/`build`/`dry-build`.

When `<cmd>` is `dry-build`, it outputs the derivations that would get built, but listing the possible downloads fails with:
```
error: operation 'addToStore' is not supported by store 'ssh://nix@nix'
Command 'nix --extra-experimental-features 'nix-command flakes' copy -s --from ssh://nix@nix --to ssh://nix@nix .'
```
Note the `.` at the end, i.e. it tries to do something with the local flake. Again: it *does* work with `build` and `switch`

### Steps to reproduce

1. Have a flake setup
2. Have build-host = target-host
3. Use `nixos-rebuild-ng dry-build`

### Expected behaviour

Also listing the possible downloads

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `not found`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444156
