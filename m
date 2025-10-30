From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: de-dupe maintainers list
Date: Thu, 30 Oct 2025 20:51:29 +0000
Message-ID: <456956.rc2479486328@nixpkgs.nixlore.dev>
In-Reply-To: <456956.patch.791bdb741662@nixpkgs.nixlore.dev>
References: <456956@nixpkgs.nixlore.dev> <456956.patch.791bdb741662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456956#discussion_r2479486328
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -667,8 +668,9 @@ let
>        # Maintainers should be inclusive of teams.
>        # Note that there may be external consumers of this API (repology, for instance) -
>        # if you add a new maintainer or team attribute please ensure that this expectation is still met.
> -      maintainers =
> -        attrs.meta.maintainers or [ ] ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ];
> +      maintainers = unique (
> +        attrs.meta.maintainers or [ ] ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ]
> +      );

Since `githubId` is required, we should be able to accomplish this without using `unique`.

Sketch, untested:

```suggestion
  maintainers =
    let
      maintainerToNameValuePair = maintainer: {
        name = toString maintainer.githubId;
        value = maintainer;
      };
      maintainers = map maintainerToNameValuePair (attrs.meta.maintainers or [ ]);
      teams = concatMap (team: map maintainerToNameValuePair (team.members or [ ])) (
        attrs.meta.teams or [ ]
      );
      result = listToAttrs maintainers // listToAttrs teams;
    in
    attrValues result;
```
