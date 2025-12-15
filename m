From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nitrokey-fido2-firmware
Date: Mon, 15 Dec 2025 05:31:06 +0000
Message-ID: <470930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470930
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

`nix-shell -p nitrokey-fido2-firmware`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/315987331

### Relevant log output

```console
nitropy fido2 util mergehex --attestation-key "8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14" --attestation-cert "../../keys/attestation/device_cert.der" --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.2
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try 'nitropy fido2 util -h' for help.

Error: No such command 'mergehex'.
make: *** [Makefile:96: release-buildv] Error 2
```

### Additional context

Upstream pynitrokey removed a few fido2 commands necessary for building the fido2 firmware since the firmware will not be updated anymore and those kept pynitrokey bound to insecure dep versions (?): https://github.com/Nitrokey/pynitrokey/issues/669. We'd need to decide on whether to:

a. keep an old pynitrokey around, probably in a separate new package
b. remove nitrokey-fido2-firmware altogether

Maintainers of the package; what's your take? Do you have additional ideas?

(see also https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3653089482)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.1571.28bb483c11a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/multisn8/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/multisn8/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/multisn8/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/multisn8/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/multisn8/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p636id3znckcwk6hyxmibwgp9jl15zn1-lix-2.93.3/share`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@amerinor01 @kiike @imadnyc


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470930
