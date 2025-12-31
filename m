From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 31 Dec 2025 18:22:57 +0000
Message-ID: <464322.rc2655749106@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2619168202@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2619168202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2655749106
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1292,6 +1292,12 @@ let
>                    disable = cfg.ttyAudit.disablePattern;
>                  };
>                }
> +              {
> +                name = "umask";
> +                enable = config.security.pam.enableUMask;

Thanks for the feedback! I implemented these changes (added a new per-service option that defaults to the global one) and amended the commit.
