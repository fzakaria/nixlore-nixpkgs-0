From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Fri, 29 Aug 2025 07:59:43 +0000
Message-ID: <425923.rc2309469900@nixpkgs.nixlore.dev>
In-Reply-To: <425923.rc2296791105@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev> <425923.rc2296791105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#discussion_r2309469900
X-GitHub-Login: ibizaman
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

I agree, this we shouldn't support this.
