From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma 6.5: Huge graphical distortions
Date: Thu, 23 Oct 2025 12:43:15 +0000
Message-ID: <454881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454881
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

@K900, I experience huge graphical distortions from https://github.com/NixOS/nixpkgs/pull/444055.
Flickering in all kind of colors, especially when the mouse moves.

I tried different kernels, different versions of the NVIDIA driver (they are all the same currently anyway) in open and closed setting, Wayland and X11 and different NVIDIA settings.

I pinned the issue on above PR by trying building my nixpkgs from https://github.com/NixOS/nixpkgs/commit/95625320bff6b09ab0d6d268626444bb9571eb57, which is one commit before the PR merge in the nixpkgs git repo (commit url `github:NixOS/nixpkgs/95625320bff6b09ab0d6d268626444bb9571eb57`).

All is great with:
```
Operating System: NixOS 25.11
KDE Plasma Version: 6.4.5
KDE Frameworks Version: 6.19.0
Qt Version: 6.9.2
Kernel Version: 6.17.3 (64-bit)
Graphics Platform: Wayland
Processors: 24 × AMD Ryzen 9 5900X 12-Core Processor
Memory: 64 GiB of RAM (62,7 GiB usable)
Graphics Processor: NVIDIA GeForce RTX 2070 SUPER
```
When I then step to the next commit https://github.com/NixOS/nixpkgs/commit/b619339061dc3e2273c9b89dce30460ae11bc0f0 (commit url `github:nixos/nixpkgs/b619339061dc3e2273c9b89dce30460ae11bc0f0`) I get Plasma 6.5 with all the issues.

I have no issues on an AMD GPU (AsRock AMD Radeon RX 7900 XT Phantom 20 GB) or integrated Intel GPU.

I didn't find anything "on the internet" about this issue with NVIDIA GPUs.

### Steps to reproduce

- Use KDE Plasma 6.5 with NVIDIA GPU
- See lots of graphical glitches

### Expected behaviour

No glitches as with AMD or Intel GPU or with KDE Plasma 6.4

### Screenshots

https://github.com/user-attachments/assets/fdc438d9-94e2-4ab4-b704-6ee7ef004881

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251021.9562532`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/va6zciirmhdnwmp76xbngfli76bc6p0z-zgq5mvjsqb32w05kxq87gclqm64m7pg7-source`

### Notify maintainers

@K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454881
