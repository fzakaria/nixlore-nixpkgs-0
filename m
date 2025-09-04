From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: handle missing packages
Date: Thu, 04 Sep 2025 09:07:27 +0000
Message-ID: <439198.rc2321362871@nixpkgs.nixlore.dev>
In-Reply-To: <439198.rc2321317178@nixpkgs.nixlore.dev>
References: <439198@nixpkgs.nixlore.dev> <439198.rc2321317178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439198#discussion_r2321362871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -22,18 +22,27 @@ let
> [...]
> +        # Fallback to `null` for these to filter them out below.
> +        package = lib.attrByPath (lib.splitString "." name) null pkgs;
> +      in
> +      {
> +        inherit name package;
> +        # TODO: Refactor this so we can ping entire teams instead of the individual members.
> +        # Note that this will require keeping track of GH team IDs in "maintainers/teams.nix".
> +        maintainers = package.meta.maintainers or [ ];

No, since team members are added to meta.maintainers anyway, at least right now.

Also see #402991.
