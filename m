From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 21:19:15 +0000
Message-ID: <488014.rc2784579308@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2783404568@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2783404568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784579308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -54,6 +34,22 @@ in
> [...]
>          '';
>        };
> +      teams = mkOption {
> +        type =
> +          let
> +            allTeams = lib.attrValues lib.teams;
> +          in
> +          lib.types.addCheck sourceList (lib.all (v: lib.elem v allTeams))

Same as https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784578725, don't think it's worth
