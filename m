From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: GSP firmware is not installed when using datacenter driver
Date: Thu, 23 Oct 2025 04:56:46 +0000
Message-ID: <454772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454772
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using `hardware.nvidia.datacenter.enable = true`, the `hardware.firmware` package does not contain the `lib/firmware/nvidia` directory where the GSP firmware should be.

This is because the firmware is [only installed in the X11-specific part of the module](https://github.com/NixOS/nixpkgs/blob/60f04cd05e4bcf8a8cc25b8aee65bebab7c5e7f0/nixos/modules/hardware/video/nvidia.nix#L642).

This results in runtime errors like the following:
```
nvidia 0000:00:1e.0: Direct firmware load for nvidia/565.57.01/gsp_tu10x.bin failed with error -2
```
### Steps to reproduce

Build the following, and look in `result/lib/firmware`.
```
(import <nixpkgs/nixos> {
  configuration = {
    nixpkgs.config = {
      allowUnfree = true;
      nvidia.acceptLicense = true;
    };

    # Choose one:
    hardware.nvidia.datacenter.enable = true; # Broken
    services.xserver.videoDrivers = [ "nvidia" ]; # Working
  };
}).config.hardware.firmware
```
### Expected behaviour

I expect GSP firmware to be installed for both the X11 and datacenter drivers.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454772
