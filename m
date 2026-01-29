From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 18:21:09 +0000
Message-ID: <485079.rc2742944159@nixpkgs.nixlore.dev>
In-Reply-To: <485079.rc2742775889@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.rc2742775889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2742944159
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

The dedicated option looks like it's more of a legacy option, since it's used to interpolate an extraConfig. There's no harm in sticking with `settings` here as you did, and would probably be my preference, but I'm fine either way. The existing option does not create the user, just sets the same settings you did.

I do think we should create a dedicated user, to ensure full isolation, as nobody is a default user that anybody could use for any reason.

Submitting upstream docs updates are a nice idea if you're motivated. :) Even just a comment indicating a dedicated user is preferred.
