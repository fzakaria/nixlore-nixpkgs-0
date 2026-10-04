From: "pkel" <pkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paseo: package size and failing daemon command
Date: Sun, 04 Oct 2026 06:46:06 +0000
Message-ID: <570078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570078
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I observe two issues with `paseo` on my machine:

1. It loads more than 2 GB from the nix cache (`paseo-0.10.2-npm-deps`).
2. I cannot start the daemon.

### Steps to reproduce
```shell
export NIXPKGS_REV=c59305bab2065cfecc4944690d9eedbb56f3a9fa

paseo=$(nix build --no-link --print-out-paths "github:NixOS/nixpkgs/$NIXPKGS_REV#paseo")
# Observation 1: 2775 MiB DL for me

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT; "$paseo/bin/paseo" daemon start --home "$tmp"
# Observation 2: Cannot find module '<...>/export.js'
```
### Expected behaviour

Smaller package; working `paseo daemon start` command

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

After observing this, I tasked an LLM to investigate. It came up with [this
patch](https://github.com/pkel/nixpkgs/commit/9da4ea44a5ed959822ec66a2bce3bf38f658eb44).
I cannot judge the quality of its work besides "works for me".

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7-200.fc44.x86_64, Fedora Linux, 44 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`

### Notify maintainers

@adamcstephens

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570078
