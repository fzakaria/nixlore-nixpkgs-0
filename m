From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 12:51:22 +0000
Message-ID: <438559.rc2311930529@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311930529
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,37 @@ let
>            "pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml"
>          ];
>  
> +        programs.nixf-diagnose.enable = true;
> +        settings.formatter.nixf-diagnose = {
> +          # In a first step, we disable variable lookup.

I feel like the _"in a first step"_ wording will age poorly.

The comment also seems inaccurate; we are disabling a whole bunch of options in the initial commit, not just "variable lookup", right?

It's likely that we'll always have _some_ rules disabled or configured, so perhaps the comment should be worded with that in mind? Or simply drop the comment as the commit message already covers it?

```suggestion
```
