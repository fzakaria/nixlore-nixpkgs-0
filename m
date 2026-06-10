From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Wed, 10 Jun 2026 05:00:59 +0000
Message-ID: <530197.rc3385621280@nixpkgs.nixlore.dev>
In-Reply-To: <530197.rc3385469357@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev> <530197.rc3385469357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#discussion_r3385621280
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -632,15 +638,16 @@ in
> [...]
>          serviceConfig = {
> -          Type = "forking";
> +          Type = "notify";
>            ExecStartPre = "${createUpsdUsers}";
>            # TODO: replace 'root' by another username.
> -          ExecStart = "${cfg.package}/sbin/upsd -u root";
> +          ExecStart = "${cfg.package}/sbin/upsd -FF -u root";
>            ExecReload = "${cfg.package}/sbin/upsd -c reload";

That seems fine. I'm not totally sure why the upstream unit file doesn't do that.
