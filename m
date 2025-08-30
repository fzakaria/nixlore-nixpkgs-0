From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: systemd cannot introspect initrd units after `switch-root`
Date: Sat, 30 Aug 2025 18:17:23 +0000
Message-ID: <438691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438691
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to `systemctl(1)`, the `switch-root` subcommand will pass the state of the initrd's system manager down to the main system _if_ the init path is omitted and systemd finds that the system manager path is identical to the currently executing systemd binary (sort of a paraphrase, read the man page for the exact words).

NixOS overrides `initrd-switch-root.service` to explicitly declare the root directory, with this confusing `${NEW_INIT}` variable, which seems to be empty in NixOS due to the lack of `/etc/switch-root.conf`.

https://github.com/NixOS/nixpkgs/blob/8fa7c7ad4c13dd85474498bf1b557ff7b4e0b93e/nixos/modules/system/boot/systemd/initrd.nix#L704-L710

In theory this _should_ tell systemd to auto detect a suitable system manager, and I would assume that it _would_ autodetect itself and proceed to pass down its own state to the system, but this seemingly doesn't happen. There are no units from the initrd that are visible from `systemctl`, the one weird exception is `initrd-switch-root.target`, which is leaked by name only; no other data for this target is available.

I'd like for this to work because it makes debugging initrd units so much easier. The only other option we are left with is to glean little bits of info from `journalctl` and directly interface with the units by booting the system with `rd.systemd.unit=rescue.target`. The latter especially isn't extremely convenient.

### Steps To Reproduce

1. Have a NixOS configuration with `boot.initrd.systemd.enable = true;`
2. Boot the system and attempt to inspect any initrd units (`systemctl status initrd-root-fs.target`)

### Additional context

Related issue: https://github.com/NixOS/nixpkgs/issues/272851

### Notify maintainers

@NixOS/systemd

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438691
