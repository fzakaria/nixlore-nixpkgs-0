From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Skaware spring 2026
Date: Tue, 26 May 2026 14:07:05 +0000
Message-ID: <521530.rc3304297092@nixpkgs.nixlore.dev>
In-Reply-To: <521530.patch.e8019539903b@nixpkgs.nixlore.dev>
References: <521530@nixpkgs.nixlore.dev> <521530.patch.e8019539903b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521530#discussion_r3304297092
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
> @@ -55,7 +54,7 @@ in
>          Type = "notify";
>          NotifyAccess = "all";
>          SyslogIdentifier = "seatd";
> -        ExecStart = "${pkgs.sdnotify-wrapper}/bin/sdnotify-wrapper ${pkgs.seatd.bin}/bin/seatd -n 1 -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
> +        ExecStart = "${lib.getExe' pkgs.s6 "s6-notify-socket-from-fd"} ${pkgs.seatd.bin}/bin/seatd -n 1 -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";

This seems to have broken seatd for me, i see logs that `seatd started` but systemd never receives readiness and stays `activating` until times out.
