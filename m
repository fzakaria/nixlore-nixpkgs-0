From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 18:54:01 +0000
Message-ID: <485079.rc2743054506@nixpkgs.nixlore.dev>
In-Reply-To: <485079.rc2742775889@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.rc2742775889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2743054506
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -1043,40 +1072,53 @@ in
> [...]
>          };
>        })
>      ];
> +
> +    # AuthorizedKeysCommand is displeased with `/nix/store` permissions
> +    services.openssh.settings = mkIf (cfg.unix.enable && cfg.unix.sshIntegration) {
> +      AuthorizedKeysCommand = "${config.security.wrapperDir}/kanidm_ssh_authorizedkeys %u";
> +      AuthorizedKeysCommandUser = "nobody";

Oki, done.
