From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 17:38:52 +0000
Message-ID: <428377.rc2231687274@nixpkgs.nixlore.dev>
In-Reply-To: <428377.patch.72299b373321@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.patch.72299b373321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2231687274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -124,6 +143,95 @@ lib.makeOverridable (
> [...]
> +              {
> +                H: .sha,
> +                h: .sha[:7], # we always shorten hashes to the default of 7 characters for reproducibility
> +                T: .tree.sha,
> +                t: .tree.sha[:7],
> +                P: [.parents[] | .sha] | join(" "),
> +                p: [.parents[] | .sha[:7]] | join(" "),
> +                an: .author.name,

Is this the Git name or the GitHub name? The latter would not be pure.
