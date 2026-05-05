From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Tue, 05 May 2026 19:36:37 +0000
Message-ID: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Any non-empty `services.qbittorrent.serverConfig` causes qBittorrent to apply its "Legacy" default mode. This causes `BitTorrent/Session/QueueingSystemEnabled` to default to `true` instead of the current upstream default, `false`, even on a fresh install.

### Steps to reproduce

```nix
services.qbittorrent = {
  enable = true;
  serverConfig.LegalNotice.Accepted = true;
};
```
After first start, the setting can be verified with
```bash
$ sudo grep queueing /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
Session\QueueingSystemEnabled=true
```

### Expected behaviour

The on-disk `qBittorrent.conf` should reflect qBittorrent's documented current default (`QueueingSystemEnabled = false`) unless the user explicitly opts in.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think two reasonable fixes would be:
1. (non-breaking, docs-only): document that Legacy default mode is enabled whenever `serverConfig` is non-empty, and recommend pinning `BitTorrent.Session.QueueingSystemEnabled = false`
2. (breaking, behavior change): set `BitTorrent.Session.QueueingSystemEnabled = lib.mkDefault false` in the module so that the on-disk value matches the stated current default upstream

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-zen1, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/connor/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/connor/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/connor/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/connor/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/35kpjdgnfzazxq14rcq5f5lzrzlqlpal-lix-2.95.1/share`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@fsnkty @undefined-landmark @K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516998
