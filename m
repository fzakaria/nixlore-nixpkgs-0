From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 31 Dec 2025 19:20:03 +0000
Message-ID: <464322.rc2655798563@nixpkgs.nixlore.dev>
In-Reply-To: <464322.patch.9f7a1598dfc8@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.patch.9f7a1598dfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2655798563
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -963,6 +970,7 @@ let
>                        || cfg.pamMount
>                        || cfg.kwallet.enable
>                        || cfg.enableGnomeKeyring
> +                      || cfg.enableUMask

You haven't added a umask rule to this "early auth" block, so this check shouldn't be added here.
