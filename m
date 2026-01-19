From: "zluda-violet" <zluda-violet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zluda: Needs Git LFS checkout (fails with `error: Invalid bitcode signature` due to missing files)
Date: Mon, 19 Jan 2026 20:02:22 +0000
Message-ID: <481739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481739
X-GitHub-Login: zluda-violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

One of our users (@Jackaed) reported an `error: Invalid bitcode signature` while trying to use ZLUDA on NixOS. ZLUDA recently switched to using Git LFS to store prebuilt bitcode files that are linked into the final compiler output, so this is likely due to not running `git lfs checkout` before building. I believe this can be fixed by adding `fetchLFS = true` to https://github.com/NixOS/nixpkgs/blob/7f805255d6eeaeb3f2fa414ee1c884ca8a0b3837/pkgs/by-name/zl/zluda/package.nix#L21.

### Steps to reproduce

Likely any CUDA program which launches a kernel will have this issue.

### Expected behaviour

Programs should not fail with `error: Invalid bitcode signature`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05pre-git`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.32.4+1`
- nixpkgs: `/nix/store/79z053i98cgkhpm20rvmybiwi7bfz7n1-Patched-nixpkgs`

### Notify maintainers

@errnoh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481739
