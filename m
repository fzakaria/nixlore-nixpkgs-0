From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Thu, 11 Jun 2026 02:45:36 +0000
Message-ID: <530197.rc3392943684@nixpkgs.nixlore.dev>
In-Reply-To: <530197.patch.8bb02d755b06@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev> <530197.patch.8bb02d755b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#discussion_r3392943684
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -632,15 +637,16 @@ in
> [...]
> -          ExecReload = "${cfg.package}/sbin/upsd -c reload";
> +          ExecStart = "${cfg.package}/sbin/upsd -FF -u root";
>            LoadCredential = lib.mapAttrsToList (
>              name: user: "upsdusers_password_${name}:${user.passwordFile}"
>            ) cfg.users;
>            Slice = "system-ups.slice";
> +          NotifyAccess = "main";
> +          PIDFile = "/var/lib/nut/upsd.pid";

This directory is unfortunate, but the situation is documented here:

https://github.com/networkupstools/nut/blob/658b24ef8410648ceca6d5a59e8690efbc8c36bc/docs/configure.txt#L1222

(fixing this is a whole new issue, along with not running this daemon as root)
