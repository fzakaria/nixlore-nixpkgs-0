From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Wed, 02 Dec 2026 06:21:31 +0000
Message-ID: <530197.rc4765563443@nixpkgs.nixlore.dev>
In-Reply-To: <530197.rc3392943684@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev> <530197.rc3392943684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#discussion_r4765563443
X-GitHub-Login: mjm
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

No, the pid path was already /run from configure, whether we set it explicitly or not. upsd uses the alt pid path, which uses the state path if not set, so that's how it's ending up in /var/lib/nut.
