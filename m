From: "steav63" <steav63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-8.4.0 freezes with unrarSupport=true during installCheckPhase
Date: Fri, 25 Jul 2025 19:59:37 +0000
Message-ID: <428438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428438
X-GitHub-Login: steav63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Add the following to home-manager configuration:
   home-manager.users.<user>.home.packages = with pkgs; [
     unrar
     (calibre.override { unrarSupport = true; })
   ];
2. Run `sudo nixos-rebuild switch`.
3. The build of calibre-8.4.0 reaches the installCheckPhase and freezes indefinitely.

https://github.com/user-attachments/assets/ab2f1f5d-efa0-486a-8f35-4b5d31fb57fb

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building calibre-8.4.0 (installCheckPhase): [end of stack trace]
No further logs. The build stays frozen (>9h) with no CPU or disk activity.
```
### Additional context

- NixOS 25.11 (unstable)
- Home Manager configuration (not systemPackages)
- Physical machine (AMD or NVIDIA GPU, 16 or 32GB RAM)
- Removing the override and building plain calibre works fine.
- Adding `unrar` separately has no effect.
- Issue seems related to calibre+unrar during installCheckPhase.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/85qypzn951m5gjwg7srkbvd7vy4c5aj3-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428438
