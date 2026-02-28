From: "dignifiedalpaca" <dignifiedalpaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: noto-fonts-subset (affecting libreoffice)
Date: Sat, 28 Feb 2026 14:32:22 +0000
Message-ID: <495219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495219
X-GitHub-Login: dignifiedalpaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

LibreOffice uses `noto-fonts-subset` (which doesn't seem to be accessible/used elsewhere), which is failing to build. Trying to build LibreOffice reproduces this.
`nix build github:NixOS/nixpkgs/nixpkgs-unstable#libreoffice`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322993935

### Relevant log output

```console
cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
Try 'cp --help' for more information.
```

### Additional context

The failing build is inside `pkgs/applications/office/libreoffice/default.nix`, and appears to only affect libreoffice-still and libreoffice-collabora for linux.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 26.05 (Yarara), 26.05.20260216.d1c15b7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/(...)/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/(...)/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/(...)/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/(...)/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/d3n69hgq7rjdqwsjsx4mygfrxv700wrs-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/gcf1p209bczcpvyd2mwa4prv8znxhx6g-source`

### Notify maintainers

@7c6f434c

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495219
