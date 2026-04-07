From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-fail2ban-exporter: init at 0.10.3, nixos/prometheus-exporters/fail2ban: init
Date: Tue, 07 Apr 2026 22:26:28 +0000
Message-ID: <494160.rc3048195566@nixpkgs.nixlore.dev>
In-Reply-To: <494160.rc2893180598@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev> <494160.rc2893180598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160#discussion_r3048195566
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -341,6 +342,27 @@ let
> [...]
> +            script = ''
> +              while [ ! -S ${conf.fail2banSocket} ]; do
> +                sleep 0.1
> +              done
> +
> +              ${pkgs.acl}/bin/setfacl -m u:${conf.user}:x $(${pkgs.coreutils}/bin/dirname ${conf.fail2banSocket})
> +              ${pkgs.acl}/bin/setfacl -m u:${conf.user}:rwx ${conf.fail2banSocket}
> +            '';

I'm sorry for letting this PR become stale. However, I just picked it up again, and found why I initially did not go with this (I agree this is far from an elegant solution). fail2ban really wants to create the socket itself, see [this](https://github.com/fail2ban/fail2ban/blob/master/fail2ban/server/asyncserver.py#L246-L256) piece of code ([permalink](https://github.com/fail2ban/fail2ban/blob/0a8356dd31bedb49c1cd3de0d5e0b3541c3530c1/fail2ban/server/asyncserver.py#L246-L256)). So in practice what happens is fail2ban recreates the managed socket with root permissions again.

We could theoretically patch this behavior by just letting the check whether fail2ban is already running only depend on the pidfile, but IMHO it's best to just go with this ACL solution. Otherwise, I have a patch ready to go that enables a systemd socket activation conditionally, and gets enabled when this exporter is enabled.

Let me know what you think :)
