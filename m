From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: point various systemd daemons to /etc/static
Date: Fri, 20 Feb 2026 09:30:40 +0000
Message-ID: <491802.rc2832256225@nixpkgs.nixlore.dev>
In-Reply-To: <491802.patch.ba8e1547428a@nixpkgs.nixlore.dev>
References: <491802@nixpkgs.nixlore.dev> <491802.patch.ba8e1547428a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491802#discussion_r2832256225
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -807,6 +802,35 @@ in
> [...]
> +        SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";
> +      }
> +      (lib.mkIf (!config.system.etc.overlay.enable) {
> +        SYSTEMD_ETC_LOCALE_CONF = "/etc/static/locale.conf";
> +        SYSTEMD_ETC_VCONSOLE_CONF = "/etc/static/vconsole.conf";
> +      })
> +    ];
> +    systemd.services."systemd-timedated".environment = lib.mkIf (!config.system.etc.overlay.enable) {

This currently breaks the timezone test, which tests the older mutable-timezone mechanism.
Fix:
```suggestion
    systemd.services."systemd-timedated".environment = lib.mkIf (!config.system.etc.overlay.enable && config.time.timeZone != null) {
```
