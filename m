From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/meta: Propagate nonTeamMaintainers if possible
Date: Mon, 04 May 2026 16:25:02 +0000
Message-ID: <516366.rc3182932676@nixpkgs.nixlore.dev>
In-Reply-To: <516366.patch.c7bbefcc6c00@nixpkgs.nixlore.dev>
References: <516366@nixpkgs.nixlore.dev> <516366.patch.c7bbefcc6c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516366#discussion_r3182932676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -571,8 +571,9 @@ let
>        );
>  
>        # Needed for CI to be able to avoid requesting reviews from individual
> -      # team members
> -      nonTeamMaintainers = attrs.meta.maintainers or [ ];
> +      # team members.
> +      # Prefer nonTeamMaintainers in case meta is copied from another package
> +      nonTeamMaintainers = attrs.meta.nonTeamMaintainers or attrs.meta.maintainers or [ ];

I agree this is better. But for the record it's still not foolproof.

For example, if a package does something like:
```nix
meta = foo.meta // {
  maintainers = foo.meta.maintainers ++ [
    lib.maintainers.bar
  ];
};
```
then `bar` will not be seen in `nonTeamMaintainers`.

In a similar example where maintainers are overridden instead of extended:
```nix
meta = foo.meta // {
  maintainers = [
    lib.maintainers.bar
  ];
};
```
the result is even more incorrect.

Without looking at the wider impl, I'm also unsure what edge cases exist with overriding _team_ maintainers.
