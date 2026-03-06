From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-fail2ban-exporter: init at 0.10.3, nixos/prometheus-exporters/fail2ban: init
Date: Fri, 06 Mar 2026 01:03:45 +0000
Message-ID: <494160.rc2893175843@nixpkgs.nixlore.dev>
In-Reply-To: <494160.patch.b6456d64faa0@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev> <494160.patch.b6456d64faa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160#discussion_r2893175843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
> @@ -0,0 +1,78 @@
> [...]
> +          ${optionalString (cfg.username != null) ''
> +            --web.basic-auth.username="${cfg.username}" \
> +            --web.basic-auth.password="$(cat ${cfg.passwordFile})" \
> +          ''}
> +          --web.listen-address="${cfg.host}:${toString cfg.port}" \
> +          --collector.f2b.socket=${cfg.fail2banSocket}
> +      '';
> +      RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";

```suggestion
      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
```
