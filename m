From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: does not reload /etc/profiles/per-user/<username>/share/systemd/user/*.service on changed X-Reload-Triggers
Date: Mon, 21 Sep 2026 10:54:40 +0000
Message-ID: <565500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565500
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

this is more of a feature request than a bug but i couldn't find any other issue template that matched better and idk if this is intended behaviour or an oversight

currently, switch-to-configuration-ng only considers services in /etc/systemd/user and /etc/systemd/system for reloads / restarts on X-*-Triggers; I think it would make sense to also do that with per-user profile (user) units

### Steps to reproduce

- have any derivation with a systemd unit with X-Reload-Triggers / X-Restart-Triggers in `$out/share/systemd/user/` and add it to `users.users.<username>.packages`
- change said X-Reload-Triggers / X-Restart-Triggers and rebuild / switch-to-configuration
- service is not reloaded / restarted

### Expected behaviour

that the services do get restarted

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

not really relevant but sure:
```md
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11.20260910.8ce4ef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kruemmelspalter/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kruemmelspalter/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kruemmelspalter/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kruemmelspalter/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i3x3d9ym1ja94vpjn14in2snyg2rpnnn-lix-2.95.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mj536gvf3r20jhkh9gpqggs4l7wdk9mk-source`
```
### Notify maintainers

@jmbaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565500
