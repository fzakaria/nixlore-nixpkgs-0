From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit: recent changes broke my system
Date: Thu, 20 Nov 2025 17:21:24 +0000
Message-ID: <463525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463525
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

recent changes to `nvidia-container-toolkit` broke my system, specifically this commit https://github.com/NixOS/nixpkgs/commit/a2e92afc50a7

display manager (gdm) fails to start and `nvidia-smi` shows no gpu. 
i have a few podman containers, some of them using the nvidia container toolkit, they also fail to start
my gpu is a 5090 and i'm using the beta open driver 580.105.08 (beta)

the parent commit works perfectly fine.

**UPDATE**: apparently this fixes the issue, there's something wrong in the `wait-for-nvidia-devices` script that my gpu does not like
```
systemd.services.nvidia-container-toolkit-cdi-generator.serviceConfig.ExecStartPre = lib.mkForce null;
```

### Steps to reproduce

```nix
hardware.nvidia-container-toolkit.enable = true;
```

### Expected behaviour

dont crash my system

### Screenshots

![Image](https://github.com/user-attachments/assets/1f9816ba-975b-4b7e-bb13-4de4c5c2c453)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20251118.6f37468`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/2dw31hn6skjzv7n6kbnvpc8z4nijmg5r-source`

### Notify maintainers

@cpcloud @christoph-heiss

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463525
