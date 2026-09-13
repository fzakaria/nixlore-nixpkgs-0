From: "SpringerJack" <SpringerJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: regression in amdgpu causes screen to freeze during boot
Date: Sun, 13 Sep 2026 15:27:24 +0000
Message-ID: <562919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562919
X-GitHub-Login: SpringerJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since #561907 my system freezes during boot. There are various reports of this already upstream, e.g. [here](https://gitlab.freedesktop.org/drm/amd/-/work_items/5803). Overriding linux-firmware with 
```nix
linux-firmware = prev.linux-firmware.overrideAttrs (_: {
    version = "20260810";
    src = final.fetchFromGitLab {
        owner = "kernel-firmware";
        repo = "linux-firmware";
        tag = "20260810";
        hash = "sha256-P/fPpqaatp8Z2GV+I/OChiWGn6AhV+8w1RMFuX/LqHc=";
    };
});
``` 
prevents the freezes. This also affects the unstable branch.

### Steps to reproduce

Rebuild with nixpkgs eaad089433ca2bb662274377d33df3d0e51ef28b with `boot.initrd.kernelModules = [ "amdgpu" ];` and `hardware.enableRedistributableFirmware` set to true. Then reboot. 

My machine uses a Radeon 680M and I do not know if other GPUs are affected.

### Expected behaviour

The screen should not freeze when amdgpu is loaded.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.05 (Yarara), 26.05.20260911.21a67dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8668jwp0y85d9yld14zk95z15akwnjzr-source`

### Notify maintainers

@fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562919
