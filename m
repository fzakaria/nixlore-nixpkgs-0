From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 04:08:24 +0000
Message-ID: <450864.rc2450372737@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2450372737
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/computed-team-list.nix b/maintainers/computed-team-list.nix
> @@ -0,0 +1,51 @@
> [...]
> +  teams = import ./team-list.nix { inherit lib; };
> +
> +  # A fast maintainer id lookup table
> +  maintainersById = lib.mapAttrs (name: values: lib.head values) (
> +    lib.groupBy (attrs: toString attrs.githubId) (
> +      lib.mapAttrsToList (name: attrs: attrs) lib.maintainers
> +    )
> +  );

This can be simplified:

```suggestion
  maintainersById = lib.mapAttrs (_: lib.head) (
    lib.groupBy (attrs: toString attrs.githubId) (
      lib.attrValues lib.maintainers
    )
  );
```

Personally, I wonder if a pipe is more readable:
```nix
maintainersById = lib.pipe lib.maintainers [
  lib.attrValues
  (lib.groupBy (attrs: toString attrs.githubId))
  (lib.mapAttrs (_: lib.head))
];
```
