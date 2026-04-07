From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locale: emit dbus signal on declarative timezone change
Date: Tue, 07 Apr 2026 20:36:35 +0000
Message-ID: <502775.rc3047728415@nixpkgs.nixlore.dev>
In-Reply-To: <502775.patch.3784ecee09b2@nixpkgs.nixlore.dev>
References: <502775@nixpkgs.nixlore.dev> <502775.patch.3784ecee09b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502775#discussion_r3047728415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -90,6 +90,25 @@ in
> [...]
>  
> +    # When time.timeZone is set declaratively, NixOS patches systemd-timedated
> +    # to reject timedatectl set-timezone (via NIXOS_STATIC_TIMEZONE). This means
> +    # the PropertiesChanged dbus signal for the Timezone property is never emitted
> +    # on activation, so running GUI applications (Thunderbird, Chromium, etc.)
> +    # don't pick up timezone changes until restarted. Emit the signal manually
> +    # after the etc activation updates the /etc/localtime symlink.
> +    system.activationScripts.timezone-notify = lib.mkIf (config.time.timeZone != null) (lib.stringAfter [ "etc" ] ''

Be aware that this is also run at boot.

Should we instead move this to a systemd unit and only activate that during system reactivation?
