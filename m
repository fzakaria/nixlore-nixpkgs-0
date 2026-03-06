From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-fail2ban-exporter: init at 0.10.3, nixos/prometheus-exporters/fail2ban: init
Date: Fri, 06 Mar 2026 01:05:27 +0000
Message-ID: <494160.rc2893180598@nixpkgs.nixlore.dev>
In-Reply-To: <494160.patch.b6456d64faa0@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev> <494160.patch.b6456d64faa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160#discussion_r2893180598
X-GitHub-Login: SuperSandro2000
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

```suggestion
            wantedBy = [ "prometheus-fail2ban-exporter.service" ];
            path = [ pkgs.acl pkgs.coreutils ]
            script = ''
              while [ ! -S ${conf.fail2banSocket} ]; do
                sleep 0.1
              done

              setfacl -m u:${conf.user}:x $(dirname ${conf.fail2banSocket})
              setfacl -m u:${conf.user}:rwx ${conf.fail2banSocket}
            '';
```
We cannot use a socket systemd unit for that?
