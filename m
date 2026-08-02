From: "spavlovich001" <spavlovich001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv: Failed to open VDPAU backend libvdpau_radeonsi.so: cannot open shared object file: No such file or directory
Date: Sun, 02 Aug 2026 09:23:31 +0000
Message-ID: <548369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548369
X-GitHub-Login: spavlovich001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

hello: I'm have internal videocard in cpu 7900X

### Steps to reproduce
```nix
environment.sessionVariables = lib.mkIf (videocard == "ryzen7000_amdgpu") {
    LIBVA_DRIVER_NAME = "radeonsi";
    VDPAU_DRIVER = "radeonsi";
  };

  hardware = {
    graphics = {
      enable = true;          
      enable32Bit = true;
      # driSupport = true;  # <-- deprecated
      extraPackages = with pkgs; [
        mesa                  
        libGL                 
        libva-vdpau-driver    
        libvdpau-va-gl        
        libva
      ];
    };
  };
```
set in config
```
vo=gpu-next
profile=gpu-hq
hwdec=auto-copy
```
```
[ffmpeg] CUDA: Cannot load libcuda.so.1
[ffmpeg] CUDA: Could not dynamically load CUDA
[ffmpeg/video] mpeg4: No support for codec mpeg4 profile 15.
[ffmpeg/video] mpeg4: Failed setup for format vaapi: hwaccel initialisation returned error.
[ffmpeg/video] mpeg4: decoding to AV_PIX_FMT_NONE is not supported.
[ffmpeg/video] mpeg4: No support for codec mpeg4 profile 15.
[ffmpeg/video] mpeg4: Failed setup for format vaapi: hwaccel initialisation returned error.
[ffmpeg/video] mpeg4: decoding to AV_PIX_FMT_NONE is not supported.
Failed to open VDPAU backend libvdpau_radeonsi.so: cannot open shared object file: No such file or directory
```
```
vdpauinfo 
display: :0.0   screen: 0
Failed to open VDPAU backend libvdpau_radeonsi.so: cannot open shared object file: No such file or directory
Error creating VDPAU device: 1
```
If I switch mpv to:
```
vo=gpu-next
profile=gpu-hq
hwdec=vulkan or hwdec=vaapi # <-- the kernel freezes (full crush system)
```
### Expected behaviour

Need a working mpv

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5-xanmod1, NixOS, 26.05 (Yarara), 26.05.6503.21ea275a7c46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/i5mpvf9wm88iwg8g07afpb8bf1i5qmf5-nixos-26.05/nixos`
 ```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548369
