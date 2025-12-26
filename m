From: "AndreiCravtov" <AndreiCravtov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.astra-monitor: cannot detect libgtop
Date: Fri, 26 Dec 2025 22:18:27 +0000
Message-ID: <474449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474449
X-GitHub-Login: AndreiCravtov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The Astra Monitor extension does not see libgtop.

### Steps to reproduce

Just include it in your packages and see 'GTop' not found or similar, even if its installed.

### Expected behaviour

It should be found

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

The reason it doesn't work is because the GTop path needs patching. I've already fixed it in [my private overlay](https://github.com/AndreiCravtov/nixos-config/blob/main/overlays/astra-monitor.nix) ([here](https://github.com/AndreiCravtov/nixos-config/blob/main/overlays/fix_astra-monitor_gtop.patch) is the patch file) by doing what is already being done [for other extensions in nixpkgs](https://github.com/NixOS/nixpkgs/blob/e981466fbb08e6231a1377539ff17fbba3270fda/pkgs/by-name/gn/gnome-shell-extensions/package.nix#L25-L32).

PS: [Gnome 49 introduces breaking changes for this patch method](https://discourse.gnome.org/t/access-to-repository-configuration-from-language-bindings-with-girepository-3-0/31257/2) so the existing two extension patches ([this](https://github.com/NixOS/nixpkgs/blob/e981466fbb08e6231a1377539ff17fbba3270fda/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch) and [this](https://github.com/NixOS/nixpkgs/blob/e981466fbb08e6231a1377539ff17fbba3270fda/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch) respectively) need to be updated accordingly (i.e. to no longer use `GIRepository.Repository.prepend_search_path` as it doesn't exist).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@honnip 
@jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474449
