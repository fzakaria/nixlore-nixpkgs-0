From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.teams: Remove .githubTeams in favor of singular .github
Date: Wed, 08 Oct 2025 16:41:37 +0000
Message-ID: <449986.rc2414453168@nixpkgs.nixlore.dev>
In-Reply-To: <449986@nixpkgs.nixlore.dev>
References: <449986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449986#discussion_r2414453168
X-GitHub-Login: wolfgangwalther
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

I don't see a reason why we would need to support `githubTeams`. This is entirely internal, just rip it out and be done.

What am I missing?
