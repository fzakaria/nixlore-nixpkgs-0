From: "tdortman" <tdortman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.nsight_systems: empty bin folder
Date: Thu, 26 Mar 2026 21:13:27 +0000
Message-ID: <503856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503856
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It seems that in version `2025.5.2.26` NVIDIA decided to change the layout of the package a bit, the bin folder now only contains symlinks into the host and target directories and the extra directory level is gone.

So the current `prePatch` ends up just wiping those symlinks and the folder never gets repopulated.

### Steps to reproduce

Install Nsight Systems `2025.5.2.26` or `2025.6.3.343` from `cudaPackages_13_1` or `cudaPackages_13_2` respectively.

```shell
NIXPKGS_ALLOW_UNFREE=1 nix build github:NixOS/nixpkgs/nixos-unstable#cudaPackages_13_1.nsight_systems --print-out-paths --no-link --impure
```

### Expected behaviour

`bin` should be populated

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@ConnorBaker @GaetanLepage @SomeoneSerge @YorikSar @samuela @prusnak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503856
