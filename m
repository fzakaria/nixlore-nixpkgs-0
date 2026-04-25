From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sat, 25 Apr 2026 11:54:01 +0000
Message-ID: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Big manpages like `man 5 configuration.nix` are rendering much slower after a recent bump of nixpkgs.

Before nixpkgs bump (commit 0726a0ecb6d4e08f6adced58726b95db924cef57):
```
$ time man -P cat 5 configuration.nix >/dev/null
man -P cat 5 configuration.nix > /dev/null  2.30s user 0.13s system 181% cpu 1.336 total
```
After nixpkgs bump (commit b12141ef619e0a9c1c84dc8c684040326f27cdcc):
```
$ time man -P cat 5 configuration.nix >/dev/null
man -P cat 5 configuration.nix > /dev/null  16.63s user 35.92s system 90% cpu 57.994 total
```
The difference is even more notable if you're doing this interactively, where before `man 5 configuration.nix` (with `PAGER=less`) would open pretty much instantaneously and now it takes dozen of seconds to open.

I think the culprit is the recent [`groff: 1.23.0 -> 1.24.1`](https://github.com/NixOS/nixpkgs/pull/481765) PR, since this is the only related change that I can find between the 2 commits.

By the way, if you use `mandoc` by setting:
```nix
documentation.man = {
  man-db.enable = false;
  mandoc.enable = true;
};
```
The problem goes away, but `mandoc` rendering is not exactly the same as `man-db`, so this is not necessary a solution but can be a workaround for affected folks for now.

### Steps to reproduce

Run the command below, it should finish in <2s instead of taking dozen of seconds:
```
$ time man -P cat 5 configuration.nix >/dev/null
```
### Expected behaviour

Opening manpages shouldn't take a long time.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

CC @afh (author of https://github.com/NixOS/nixpkgs/pull/481765) @pSub (maintainer)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513348
