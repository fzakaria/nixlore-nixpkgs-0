From: "2nod" <2nod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: git status crashes in precompose_utf8_readdir on aarch64-darwin
Date: Sat, 28 Mar 2026 09:09:51 +0000
Message-ID: <504323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504323
X-GitHub-Login: 2nod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The Nix-provided git 2.53.0 crashes on macOS arm64 when running `git status` in a
  repository with many UTF-8 filenames.

  Observed behavior:
  - `git status` crashes
  - `git status --untracked-files=no` does not crash
  - `/usr/bin/git status` does not crash on the same repository

  `lldb` shows the crash in:

  __chk_fail_overflow
  __strlcpy_chk
  precompose_utf8_readdir
  read_directory_recursive
  read_directory
  fill_directory
  wt_status_collect
  cmd_status

  This looks like a macOS-specific overflow check failure during Unicode precomposition /
  directory traversal.

### Steps to reproduce

1. Use the Nix-provided `git` on macOS arm64
  2. Run `git status` in a repository containing many long UTF-8 filenames
  3. Observe that the process crashes

  Notes:
  - `git status --untracked-files=no` avoids the crash
  - `/usr/bin/git status` works on the same repository

### Expected behaviour

`git status` should complete normally without crashing.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

  Versions:

  $ git --version
  git version 2.53.0

  $ which git
  /etc/profiles/per-user/user/bin/git

  $ /usr/bin/git --version
  git version 2.39.5 (Apple Git-154)

  $ nix --version
  nix (Determinate Nix 3.15.1) 2.33.0

  Backtrace:

  __chk_fail_overflow
  __strlcpy_chk
  precompose_utf8_readdir
  read_directory_recursive
  read_directory
  fill_directory
  wt_status_collect
  cmd_status

  Relevant registers at the trap:

  x2 = 0x125  # 293
  x3 = 0x100  # 256

### System metadata

  - system: `aarch64-darwin`
  - host os: `Darwin 24.6.0, macOS 15.7.4`
  - multi-user?: `yes`
  - sandbox: `no`
  - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
  - nixpkgs: `/nix/store/0zjk4bg7bw2zsh3w0rnyn4b4hfiw0s9n-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504323
