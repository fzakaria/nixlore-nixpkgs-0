From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: love: fails to launch on darwin
Date: Sun, 21 Sep 2025 22:14:55 +0000
Message-ID: <445083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445083
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```console
dyld: lazy symbol binding failed: Symbol not found: ___PHYSFS_platformInit
  Referenced from: /nix/store/9m3rkhh6ix7qzj5k4pqm0jzyl6b0k5d5-love-11.5/lib/liblove-11.5.so
  Expected in: flat namespace

dyld: Symbol not found: ___PHYSFS_platformInit
  Referenced from: /nix/store/9m3rkhh6ix7qzj5k4pqm0jzyl6b0k5d5-love-11.5/lib/liblove-11.5.so
  Expected in: flat namespace

[1]    50565 abort      result/bin/love
```

### Steps to reproduce

Build `love` in darwin from master branch. Then run

```shell
result/bin/love
```

### Expected behaviour

Runs.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I indeed cannot find `___PHYSFS_platformInit` in the upstream source, but I found `__PHYSFS_platformInit`:

https://github.com/love2d/love/blob/11.5/src/libraries/physfs/physfs_platform_apple.m#L19-L22

~~By the way, maybe we should have used `versionCheckHook` to avoid errors like this.~~ Nevermind, `result/bin/love --version` succeeds.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.7.10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ilwpca5ykjz25f0sd55g66k25gpmi3ld-nixpkgs/nixpkgs`

### Notify maintainers

@7c6f434c @DannyDannyDanny (author of #444969)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445083
