From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove continuation escape at end of commands
Date: Tue, 17 Mar 2026 15:30:20 +0000
Message-ID: <497857.rc2947650847@nixpkgs.nixlore.dev>
In-Reply-To: <497857.r3961727444@nixpkgs.nixlore.dev>
References: <497857@nixpkgs.nixlore.dev> <497857.r3961727444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497857#discussion_r2947650847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -797,11 +797,9 @@ in
> [...]
> -                    cfg.database.passwordFile != null
> -                  ) "--dbpassfile ${lib.escapeShellArg cfg.database.passwordFile}"
> -                } \
> +                ${optionalString (
> +                  cfg.database.passwordFile != null
> +                ) "--dbpassfile ${lib.escapeShellArg cfg.database.passwordFile}"}
>                '';
>          in

This is a false positive and actually used as intended below. Please revert.
