From: "Katherine1" <Katherine1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: Legacy 580 drivers not available
Date: Thu, 26 Mar 2026 13:00:13 +0000
Message-ID: <503740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503740
X-GitHub-Login: Katherine1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Legacy 580 drivers can't be installed. NixOS reports that they don't exist even though the legacy 580 drivers were added to nvidia-x11.

### Steps to reproduce

1. Set hardware.nvidia.package to config.boot.kernelPackages.nvidiaPackages.legacy_580
2. rebuild

### Expected behaviour

580 drivers should be installed in the new generation.

### Screenshots

_No response_

### Relevant log output

```console
       error: attribute 'legacy_580' missing
       at /nix/store/sr4v5s6an7zvlc33s7mah8rl1l7aw54k-source/modules/graphics/nvidia.nix:18:23:
           17|             #package = config.boot.kernelPackages.nvidiaPackages.stable;
           18|             package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
             |                       ^
           19|       #  let
       Did you mean one of legacy_340, legacy_390, legacy_470 or legacy_535?
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."poplar".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

It looks like the legacy drivers were added to nvidia-x11, but not top-level/linux-kernels.nix, and this is likely why the nvidia drivers are not available. I think this is an easy one-line fix, however I'm not familiar with how to test nixpkgs changes locally, so I don't feel confident jumping in and submitting the fix myself at this moment. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@Kiskae 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503740
