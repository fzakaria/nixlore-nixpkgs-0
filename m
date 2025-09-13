From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/initrd: race condition between devices and systemd-modules-load
Date: Sat, 13 Sep 2025 20:05:31 +0000
Message-ID: <428775.c3288788979@nixpkgs.nixlore.dev>
In-Reply-To: <428775@nixpkgs.nixlore.dev>
References: <428775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428775#issuecomment-3288788979
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't know if there's a general solution here for us... Ordering `udev` after `systemd-modules-load` is certainly not correct; those things should be able to happen in parallel without issue. Frankly, I think LVM2's userspace code should be automatically loading these modules itself when needed; that would be a general solution.

In the meantime, I think a much more effective workaround would be:

```
boot.extraModprobeConfig = ''
  softdep dm_mod pre: raid1 dm_raid
'';
```
