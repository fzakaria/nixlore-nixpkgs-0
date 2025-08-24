From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Sun, 24 Aug 2025 20:09:40 +0000
Message-ID: <425923.rc2296791105@nixpkgs.nixlore.dev>
In-Reply-To: <425923.patch.0eb5341f77f3@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev> <425923.patch.0eb5341f77f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#discussion_r2296791105
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -224,6 +548,28 @@ in
> [...]
>            ${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}
>          '';
> +      postStart = ''
> +        export LLDAP_URL=http://127.0.0.1:${toString cfg.settings.http_port}
> +        export LLDAP_ADMIN_USERNAME=${cfg.ensureAdminUsername}
> +        export LLDAP_ADMIN_PASSWORD=${
> +          if cfg.ensureAdminPassword != null then cfg.ensureAdminPassword else ""
> +        }

Setting this will mean, that an admin password is written to `/nix/store`. In this case it will even be linked to `/etc/systemd`. I'd not even treat this as a warning, but not support it outright.
