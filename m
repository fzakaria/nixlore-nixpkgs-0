From: "alf" <alf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: 620.73.04: nvidia_drv.so can't load libnvidia-allocator.so.1, which breaks PRIME sync
Date: Mon, 07 Dec 2026 09:36:04 +0000
Message-ID: <598676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598676
X-GitHub-Login: alf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

With hardware.nvidia.prime.sync.enable = true on 620.73.04 (nixos-26.11, dd3cfca), the internal panel stays black. The same setup worked on 595.71.05 (nixos-26.05).

The X log shows:

`(EE) NVIDIA: Couldn't open libnvidia-allocator.so.1`

620's `nvidia_drv.so` loads `libnvidia-allocator.so.1` at runtime, but the driver has no RPATH. The library is in `/run/opengl-driver/lib`, and X doesn't search there. Without it, the NVIDIA provider has no Source Output capability (cap: 0x0), so the display-setup `xrandr --setprovideroutputsource modesetting NVIDIA-0` fails with BadValue.

The 595 driver didn't load this library, so this is new with 620.

Workaround:

```
hardware.nvidia.package =
  config.boot.kernelPackages.nvidiaPackages.stable.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      patchelf --add-rpath /run/opengl-driver/lib \
        $bin/lib/xorg/modules/drivers/nvidia_drv.so
    '';
  });
```

With this, the error is gone, PRIME sync links and the panel works. The package should probably set this RPATH on nvidia_drv.so itself.

Hardware: ThinkPad X1 Extreme Gen 2, Intel UHD 630 + Quadro T2000 Mobile, kernel 6.18.66, xorg-server 21.1.25.


### Steps to reproduce

Upgrade from 26.05 to 26.11 when using nvidia prime.

### Minimal reproducer

```nix

```

### Expected behaviour

Should just work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-26.11, nixos-hardware, unstable"`
 - channels(alf): `""`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

- Jeroen van Leusen, @Kiskae
- Edward Tjörnhammar, @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598676
