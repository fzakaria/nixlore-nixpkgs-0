From: "praetortuicu" <praetortuicu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Tue, 21 Oct 2025 15:45:49 +0000
Message-ID: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246
X-GitHub-Login: praetortuicu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The main issue is that connecting to the internet via wifi is not possible (right now working on ethernet cable).
 `nmcli device status` only returns the ethernet and loopback (wifi doesn't show up at all).

### Steps to reproduce

Information about my machine and Nix + kernel:
Laptop device: Dell Vostro 3520
`uname -r` returns: 6.12.53
`lspci -nn | grep -i network` returns:
0000:00:14.3 Network controller [0280]: Intel Corporation Alder Lake-P PCH CNVi WiFi [8086:51f0] (rev 01)
BIOS version is 1.34.0 as returned by `cat /sys/class/dmi/id/bios_{vendor,version,date}`.

### Expected behaviour

WiFi working as intended, no errors regarding iwlwifi firmware load on boot, `nmcli device status` shows the wifi interface` 

### Screenshots

_No response_

### Relevant log output

```console
`sudo dmesg | grep iwlwifi` returns [iwlwifi.log](https://github.com/user-attachments/files/23023757/iwlwifi.log).
```

### Additional context

I have had some difficulties with iwlwifi for some time now- either freezing my laptop (when I was using Manjaro) and this disappearing thing started happening when I switched to NixOS about 8 months ago. Appearing at random, at first, it used to be fixed with a simple `sudo modprobe -r iwlwifi` and then starting it back up again. Then it used to require a reboot. Then it used to require 3-5 reboots. Sometimes I could start the laptop without it acting up. For about a week now it stopped working altogether. No amount of rebooting works anymore and without an ethernet cable I can't connect to the internet.

Whenever booting the machine, log dumps like to the one linked in the log section appear on the screen, ending with error messages.

A different (closed) issue recommended including `hardware.enableRedistributableFirmware = true;` in the `hardware-configuration.nix` file. I did this, but it did not help.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.811497.33c6dca0c0cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/fi8hp0d5i62ny4n7pbw3nbx3c8zdzd8w-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454246
