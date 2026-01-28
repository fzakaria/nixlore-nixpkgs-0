From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/config/users-groups.nix: homeMode not applied when createHome is true
Date: Wed, 28 Jan 2026 06:08:05 +0000
Message-ID: <484632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484632
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`users.users.<name>.homeMode` is ignored even when `users.users.<name>.createHome` is true for that same user.

### Steps to reproduce

1. Set `users.mutableUsers=false;`.
1. For some user, set `users.users.<name>.isSystemUser=true;` and `users.users.<name>.createHome=true;` and `homeMode` to any non-default value.
1. Apply your config.

### Expected behaviour

We expect the users' home directory to have the non-default permission that was set.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Documentation for `users.users.<name>.homeMode` states:

> The user’s home directory mode in numeric format. See `chmod(1)`. The mode is only applied if `users.users.<name>.createHome` is true.

However, with `isSystemUser=true;` and `createHome=true;`, `homeMode` is ignored. Searching the current version of `users-groups.nix`, it seems that the problem is that there is only one use of `homeMode` and it is gated on `isNormalUser=true;` (see [permalink](https://github.com/NixOS/nixpkgs/blob/95bb827dd68f1ee92679cadc3ed08a17b2c14b77/nixos/modules/config/users-groups.nix#L484-L490)).

Since I don't know what the intended behavior is, I'm not sure what fix to submit. My guess is that it's the documentation for `homeMode` that is wrong, and should be updated to reflect the code, but perhaps it is the code that's wrong.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`

This report is from a remote machine with no configuration.nix running nixos-25.11 at commit `1cd347bf3355fce6c64ab37d3967b4a2cb4b878c`. I guess that is why the revision shows up as "pre-git".

### Notify maintainers

There are no maintainers listed in the file, and I've never contributed to nixpkgs before and am unsure how to find the maintainers for this module.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484632
