From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/btrfs-heatmap: wrapper's target executable is not elf
Date: Thu, 15 Oct 2026 23:14:56 +0000
Message-ID: <574641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574641
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

btrfs-heatmap's setcap wrapper fails the elf check re-added in https://github.com/NixOS/nixpkgs/pull/570085

### Steps to reproduce

programs.btrfs-heatmap.enable = true;

### Expected behaviour

builds fine

### Screenshots

_No response_

### Relevant log output

```console
Checking that Nix store paths of all wrapped programs exist and are ELF executables... FAIL
The target executable /nix/store/85nnpgrlsn22r28jnjk7q1n9pgg4q5jv-btrfs-heatmap-9/bin/btrfs-heatmap is not an ELF! This is a security risk.
Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections.
```

### Additional context

- Broken after #570085

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261014.319e4ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/5vs4qbrqmz85cghh9iphcwybaxgjpqvq-source`



### Notify maintainers

@SandaruKasa (me, lol)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574641
