From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux and bash-completion: Conflicting completion files
Date: Fri, 14 Nov 2025 20:45:21 +0000
Message-ID: <461700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461700
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

These packages both install a file at `share/bash-completion/completions/tmux` and thus cannot be installed together in a profile.  The cause is that the `tmux` package installs bash completions, while completions for tmux were added in `bash-completion` 2.17.0 (see https://github.com/scop/bash-completion/releases/tag/2.17.0), which was upgraded to in #457461.  Presumably the solution is to remove the completion file from one of these packages, although I can't say which is better to keep.

### Steps to reproduce

Try to install `tmux` and `bash-completion` together.

### Expected behaviour

They should be able to coexist.

### Screenshots

_No response_

### Relevant log output

```console
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/1khxyciyd9j1parwnzdsb0q24lv5d4cj-tmux-3.5a/share/bash-completion/completions/tmux' and
  `/nix/store/an1k68bpqj8sas0zcd3dq33pjkphkb8a-bash-completion-2.17.0/share/bash-completion/completions/tmux'
hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
hint: `pkgs.nix-diff` can be used to compare derivations
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.41+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jn20lhs4xvlvi0xz334l518pn36gfphv-nixpkgs/nixpkgs`

### Notify maintainers

@fpletz @philiptaron @trofi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461700
