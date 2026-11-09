From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: properly handle NixOS modules imported by directory name
Date: Mon, 09 Nov 2026 14:11:08 +0000
Message-ID: <585212.rc4513641098@nixpkgs.nixlore.dev>
In-Reply-To: <585212.patch.7f4c8d4453be@nixpkgs.nixlore.dev>
References: <585212@nixpkgs.nixlore.dev> <585212.patch.7f4c8d4453be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585212#discussion_r4513641098
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -114,10 +114,21 @@ let
> [...]
> +  # in the `file` argument, it will be represented by the full path to default.nix.
> +  # If `file` ends with "/default.nix", we need to match against both.
> +  ownersFor =
> +    owners: file:
> +    (owners.${file} or [ ])
> +    ++ lib.optionals (lib.hasSuffix "/default.nix" file) (
> +      owners.${lib.removeSuffix "/default.nix" file} or [ ]
> +    );

This essentially says:

> If file is a `default.nix`, also include the owners of its directory

This makes me wonder: should we resolve owners for every segment of the filepath? That'd feel like less of a 'special case'. I.e. something like:
```nix
ownersFor' =
  owners: pathSegments:
  let
    file = concatStringSep "/" pathSegments;
    fileOwners = owners.${file} or [ ];
    parentOwners = optionals (length pathSegments > 1) (
      ownersFor' owners (dropEnd pathSegments)
    );
  in
  fileOwners ++ parentOwners;

ownersFor =
  owners: file:
  ownersFor' owners (splitString "/" file);
```

That'd solve the general case of someone owning a directory tree but not explicitly owning every file within it. Maintainers would need to be careful to avoid listing themselves as maintainer for a large tree, to avoid being pinged for modules they aren't interested in.
