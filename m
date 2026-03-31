From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Tue, 31 Mar 2026 16:32:08 +0000
Message-ID: <499098.c4163915483@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4163915483
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. In my config I have set `services.automatic-timezoned.enable = true;`. Many apps are affected: Chrome, Slack, VS Code, [Beeper](https://github.com/NixOS/nixpkgs/issues/505374).

```
> readlink -m /etc/localtime
/nix/store/8i1vdm6jfvvchysfbymf1gxd54danazj-tzdata-2025c/share/zoneinfo/Africa/Casablanca

> echo ${TZ:-not set}
not set

> echo $TZDIR
/etc/zoneinfo

> file -L /etc/localtime
/etc/localtime: timezone data (fat), version 2, no gmt time flags, no std time flags, no leap seconds, 95 transition times, 5 local time types, 12 abbreviation chars
```
