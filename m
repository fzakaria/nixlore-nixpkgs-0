From: "yd-null" <yd-null@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: rotate all configured log files
Date: Wed, 02 Sep 2026 13:27:20 +0000
Message-ID: <558041.rc3914582183@nixpkgs.nixlore.dev>
In-Reply-To: <558041.rc3912602950@nixpkgs.nixlore.dev>
References: <558041@nixpkgs.nixlore.dev> <558041.rc3912602950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558041#discussion_r3914582183
X-GitHub-Login: yd-null
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -503,9 +503,32 @@ in
> [...]
> +        create = "640 ${cfg.user} ${cfg.group}";
> +        rotate = 5;
> +        compress = true;
> +        delaycompress = true;
> +        nomail = true;
> +        postrotate = ''
> +          ${getExe' pkgs.systemd "systemctl"} kill --kill-whom=main --signal=USR2 pihole-ftl.service 2>/dev/null || true
> +        '';

Pi-hole documents SIGUSR2 here:
[https://docs.pi-hole.net/ftldns/signals/#sigusr2](https://docs.pi-hole.net/ftldns/signals/#sigusr2)

`systemctl kill --kill-whom=main --signal=USR2` sends the same signal using systemd to identify the FTL process instead of reading `/run/pihole-FTL.pid`.

May be worth adding a comment above `postrotate` linking to the Pi-hole signals documentation? Happy to add that if preferred.



This then matches a standard Pi-hole installation.
`installLogrotate()` copies the template to `/etc/logrotate.d/pihole`:
[https://github.com/pi-hole/pi-hole/blob/master/automated%20install/basic-install.sh#L1613-L1645](https://github.com/pi-hole/pi-hole/blob/master/automated%20install/basic-install.sh#L1613-L1645)

The installed configuration sends `SIGUSR2` after rotating `pihole.log`:
[https://github.com/pi-hole/pi-hole/blob/master/advanced/Templates/logrotate](https://github.com/pi-hole/pi-hole/blob/master/advanced/Templates/logrotate)
