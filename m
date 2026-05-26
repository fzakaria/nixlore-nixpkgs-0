From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: Not working correctly
Date: Tue, 26 May 2026 07:10:23 +0000
Message-ID: <524342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524342
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

I upgraded experimentally from 25.11 where nVidia works just fine to 26.05. Upon doing so, a bunch of games no longer work (complaining I lack DX12 specifically), or otherwise not launching (GTA IV has a mod installed that also makes it use it's own DXVK, as a side effect, and it fails as well. Vulkan issue?).

Gnome says the Graphics are "Unknown" (and seems to be working but with weirdness like slowdowns), Vulkan seems to only work somtimes, and CUDA/NVENC/DEC is not available. nvidia-smi and btop both correctly show GPU usage however. I can run GTA V Legacy, but Modern GTA V fails. Cyberpunk 2077 fails to launch entirely. OBS only has software encoding despite previously offering hardware accelerated encoding.

Notably the behaviour does not change whether I use an official nixos kernel or the cachyos kernel that I am using.

### Steps to reproduce
```
      services.xserver.videoDrivers = [ "nvidia" ];
      hardware = {
        graphics.enable = true;
        cpu.amd.updateMicrocode = true;
        nvidia = {
          package = config.boot.kernelPackages.nvidiaPackages.stable;
          open = true;
          modesetting.enable = true;
        };
      };
```
```
      kernelParams = [
        "nvidia.NVreg_EnableResizableBar=1"
        "nvidia-drm.modeset=1"
        "nvidia-drm.fbdev=1"
      ];
```
This works correctly in 25.11 and fails in 26.05.

### Expected behaviour

More Functional I guess? I'm not sure what's changed but there's just a whole lot of oddities going on like the Gnome and CUDA/NVENC notes.

### Screenshots

https://github.com/user-attachments/assets/0ce3021e-cc0f-45ce-95e5-178729435364

https://github.com/user-attachments/assets/1698abf2-51f2-4cb5-9e32-577970962a3e

https://github.com/user-attachments/assets/cac4f9b5-fd0a-4e68-89d4-c97959ab48a7

https://github.com/user-attachments/assets/dffbd921-0250-45ad-80b6-905a7762a5ae

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

✔ >>  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260524.705e992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/nmcl84605abyizaviws06rwzcvkgpn52-source`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524342
