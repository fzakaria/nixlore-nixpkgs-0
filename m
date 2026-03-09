From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-fail2ban-exporter: init at 0.10.3, nixos/prometheus-exporters/fail2ban: init
Date: Mon, 09 Mar 2026 15:28:12 +0000
Message-ID: <494160.rc2906177249@nixpkgs.nixlore.dev>
In-Reply-To: <494160.rc2893180598@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev> <494160.rc2893180598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160#discussion_r2906177249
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

Because that would require a change to the fail2ban module (if we do it right, would be a bit weird if we have a conditional systemd socket activation only in the Prometheus exporters module I think), which means breaking changes in the next NixOS release because of a single prometheus exporter addition. Setting ACLs using a service that runs as root, then running the exporter NOT as root seemed like the best solution to me.
