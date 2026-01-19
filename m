From: "k-rodgers" <k-rodgers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $HOME set to / when moving from 25.05 channel to 25.11
Date: Mon, 19 Jan 2026 13:54:19 +0000
Message-ID: <481635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481635
X-GitHub-Login: k-rodgers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I have a channels-based server for my homelab that I've been upgrading since 23.11 (per the `system.stateVersion` in my `configuration.nix`).

Upgrades each six months have gone perfectly untill recently, when I tried moving from 25.05 to 25.11. When I did, my `$HOME` environment variable gets set to `/`.

## Steps to reproduce

1. Change channel to 25.11:

```
[kyle@server:~]$ sudo nix-channel --add https://nixos.org/channels/nixos-25.11 nixos
```

2. Do an update, and reboot:

```
[kyle@server:~]$ sudo nixos-rebuild boot --upgrade-all
reboot
```

3. Check `$HOME` (and I noticed the prompt in my path changed):

```
[kyle@server:/home/kyle]$ echo $HOME
/
```

I can easily reproduce this by switching back and forth between the 25.05 and 25.11 channels.

## Other info
System arch: x86_64
Channels: nixos-25.05 and nixos-25.11 as `nixos` (to reproduce), unstable as `nixpkgs-unstable` to get some newer packages in my config.

I'm happy to gather whatever logs are needed for this to help.

Thanks for all you do!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481635
