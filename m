From: "cvandesande" <cvandesande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Tue, 26 May 2026 09:42:24 +0000
Message-ID: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389
X-GitHub-Login: cvandesande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

  On `nixos-26.05` beta / pre-release, a swap device configured with `swapDevices.*.randomEncryption.enable = true` is initialized successfully at boot, but the generated systemd `.swap` unit times out waiting for the dm-crypt mapper device.

  The mapper device exists after boot and manual `swapon` succeeds, but systemd does not consider the device active because udev reports `SYSTEMD_READY=0`.

  I am reporting this before the final 26.05 release because it appears to be a boot regression in the NixOS random-encrypted-swap path. 

  After a 90 second timeout the boot succeeds but without a swap device.


### Steps to reproduce

  Use a swap device with random encryption, for example via Disko:

  ```nix
  content = {
    type = "swap";
    randomEncryption = true;
    priority = 100;
    discardPolicy = "both";
  };

  The evaluated NixOS config is:

  swapDevices = [
    {
      device = "/dev/disk/by-partlabel/disk-main-swap";
      realDevice = "/dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap";
      deviceName = "dev-disk-byx2dpartlabel-diskx2dmainx2dswap";
      priority = 100;
      discardPolicy = "both";
      options = [ "defaults" ];
      randomEncryption = {
        enable = true;
        cipher = "aes-xts-plain64";
        source = "/dev/urandom";
        allowDiscards = true;
        keySize = null;
        sectorSize = null;
      };
    }
  ];
```
  Boot the system.


### Expected behaviour

The random-encrypted swap device should be initialized and activated during boot without a 90 second timeout.

### Screenshots

_No response_

### Relevant log output

```console
The generated mkswap-* service succeeds:

  May 26 10:26:16 nuc systemd[1]: Starting Initialisation of swap device /dev/disk/by-partlabel/disk-main-swap...
  May 26 10:26:16 nuc mkswap-dev-disk-byx2dpartlabel-diskx2dmainx2dswap-start[872]: Setting up swapspace version 1, size = 16 GiB
  May 26 10:26:16 nuc systemd[1]: Finished Initialisation of swap device /dev/disk/by-partlabel/disk-main-swap.

  Then the generated .swap unit times out:

  May 26 10:27:46 nuc systemd[1]: dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dmainx2dswap.device: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dmainx2dswap.device/start timed out.
  May 26 10:27:46 nuc systemd[1]: Timed out waiting for device /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap.
  May 26 10:27:46 nuc systemd[1]: Dependency failed for /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap.
  May 26 10:27:46 nuc systemd[1]: dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dmainx2dswap.swap: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartlabel\x2ddiskx2dmainx2dswap.swap/start failed with result 'dependency'.

  After boot:

  swapon --show

  shows no active swap.

  The mapper exists:

  /dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap -> ../dm-1
```

### Additional context

I did use an LLM-based assistant, OpenAI GPT-5/Codex, to help debug the issue, collect relevant commands, and draft this report.  I manually reviewed the report before submission; the logs and command outputs are from my system.

I'm also reachable and willing to help test solutions, or provide more data.

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260524.705e992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/nmcl84605abyizaviws06rwzcvkgpn52-source`



### Notify maintainers

The swap.nix module doesn’t declare a meta.maintainers block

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524389
