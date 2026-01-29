From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:36:09 +0000
Message-ID: <485079.rc2742775889@nixpkgs.nixlore.dev>
In-Reply-To: <485079.patch.7ae6c9bf88b3@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.patch.7ae6c9bf88b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2742775889
X-GitHub-Login: adamcstephens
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

I'd prefer we create a standalone user for this, which is also recommended in the sshd_config man page.
