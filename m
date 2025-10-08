From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.teams: Remove .githubTeams in favor of singular .github
Date: Wed, 08 Oct 2025 16:45:34 +0000
Message-ID: <449986.rc2414462182@nixpkgs.nixlore.dev>
In-Reply-To: <449986.rc2414453168@nixpkgs.nixlore.dev>
References: <449986@nixpkgs.nixlore.dev> <449986.rc2414453168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449986#discussion_r2414462182
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -63,7 +63,18 @@ let
> [...]
> +          lib.teams.${team}: Specifying .githubTeams is not supported anymore, use singular .github instead
> +        '';
> +        attrs
> +        // lib.optionalAttrs (attrs ? github) {
> +          githubTeams = lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
> +            lib.teams.*.githubTeams is deprecated in favor of the singular lib.teams.*.github
> +          '' [ attrs.github ];
> +        }

But yeah, nobody should be using this, so I'd also be fine just ripping it out if there's a preference for that
