From: "kingguppy" <kingguppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clevis: clevis-decrypt-tang fails during boot due to "curl: command not found"
Date: Sat, 14 Feb 2026 14:12:35 +0000
Message-ID: <490395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490395
X-GitHub-Login: kingguppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

For several months I was successfully using clevis with a tang server to unlock a LUKS device at boot. Since upgrading NixOS today, I get an error during boot and my device does not unlock via tang server.

### Steps to reproduce

Some potentially relevant configuration:
```nix
boot.loader.systemd-boot.enable = true;
boot.initrd.systemd.enable = true;
boot.initrd.systemd.network.enable = true;
boot.initrd.systemd.network.wait-online.extraArgs = [ "-4" ];
boot.initrd.clevis = {
  enable = true;
  useTang = true;
  devices."[...]".secretFile = /etc/secrets/[...].pwe;
};
```

### Expected behaviour

The device should have been unlocked via the tang server

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/19vvjpa3si4lw3hwb2wl65w58wshx5v3-clevis-21/bin/clevis-decrypt-tang: line 104: curl: command not found
cryptsetup-clevis-cryptroot-start[536]: Error communicating with server [...]
```

### Additional context

I suspect that this is caused by the recently merged PR https://github.com/NixOS/nixpkgs/pull/382585 - this removed `curl` from `systemd.extraBin` in `nixos/modules/system/boot/clevis.nix`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490395
