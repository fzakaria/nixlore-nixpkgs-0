From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Sun, 12 Oct 2025 09:38:39 +0000
Message-ID: <448477.rc2423453469@nixpkgs.nixlore.dev>
In-Reply-To: <448477.rc2423453033@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev> <448477.rc2423453033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#discussion_r2423453469
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
> @@ -42,6 +42,10 @@ in
>  
>      systemd.timers.fstrim = {
>        timerConfig = {
> +        # https://github.com/util-linux/util-linux/blob/master/sys-utils/fstrim.timer

```console
$ systemctl cat fstrim.timer

# /etc/systemd/system/fstrim.timer
[Unit]
Description=Discard unused filesystem blocks once a week
Documentation=man:fstrim
ConditionVirtualization=!container
ConditionPathExists=!/etc/initrd-release

[Timer]
OnCalendar=weekly
AccuracySec=1h
Persistent=true
RandomizedDelaySec=100min

[Install]
WantedBy=timers.target

# /nix/store/jwqwj5jbypyz8ap09hbp15p82icjhj9a-system-units/fstrim.timer.d/overrides.conf
[Unit]

[Timer]
OnCalendar=
OnCalendar=weekly


[Install]
WantedBy=timers.target
```
