From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rbenv: installPhase doesn't install everything
Date: Sun, 12 Jul 2026 18:36:36 +0000
Message-ID: <541138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541138
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `installPhase` moves `libexec` to `$out` but fails to similarly move the `share` and `rbenv.d` directories.

Failure to copy `share` means the man page isn't installed and similarly `rbenv help` fails as that tries to show the man page. `rbenv.d` is used by `rbenv` for hooks in some manner.

### Steps to reproduce

1. Run `nix-shell -p rbenv`
2. Run `rbenv help`
3. Run `man rbenv`

### Expected behaviour

The man page for `rbenv` should be shown as the result of each of steps 2 and 3.

**Current behavior:**
```console
$ nix-shell -p rbenv
$ rbenv help
No manual entry for rbenv
$ man rbenv
No manual entry for rbenv
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs-26.05-darwin"`
 - nixpkgs: `/Users/steve/.nix-defexpr/nixpkgs`



### Notify maintainers

@fzakaria 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541138
