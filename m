From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbcl.withPackages: error from all standard methods to change ASDF search path
Date: Wed, 10 Sep 2025 23:07:45 +0000
Message-ID: <441912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441912
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When calling `asdf:load-system` after using any known method to add the current working directory to the ASDF registry there is an error `Only one inherited configuration allowed: ":"`. This means that the derivations produced by the `withPackages` functions on all lisp wrappers in nixpkgs are not very useful for dev shells for projects which use ASDF.

### Steps to reproduce

1. Enter a nix shell with `sbcl.withPackages (_: [])` or `ecl.withPackages (_: [])`, etc
2. Start the lisp interpreter
3. Run `(require :asdf)` or `(load (ext:getenv "ASDF"))`
4. Run any of `(push (truename ".") asdf:*central-registry*)`, `(asdf:load-asd (merge-pathnames "foo.asd" (truename ".")))`, `(asdf:initialize-source-registry '(:source-registry :inherit-configuration (:directory #P"/home/user/projects/foo/")))`
5. If the error has not already been triggered, run `(asdf:load-system :foo)`

### Expected behaviour

There should be no errors and `asdf:load-system` should return `T`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250829-f4bdddf
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jeremy/.config/nix/nix.conf:/nix/store/isf5nqpa86n5m8vpz76l8k49j666xjf3-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/nix/store/isf5nqpa86n5m8vpz76l8k49j666xjf3-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jeremy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jeremy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jeremy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6394ahwbn4dyc44iifmm4392z1j1v1dp-lix-2.94.0-dev-pre20250829-f4bdddf/share`
 - channels(jeremy): `"home-manager-23.05.tar.gz"`
 - channels(root): `"my-config, nixpkgs-stable-23.11"`
 - nixpkgs: `/etc/current-nixpkgs`

### Notify maintainers

@Uthar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441912
