From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.quoteArgs
Date: Tue, 05 Aug 2025 12:04:52 +0000
Message-ID: <430131.rc2254143771@nixpkgs.nixlore.dev>
In-Reply-To: <430131.patch.6ee284dffdd5@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev> <430131.patch.6ee284dffdd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131#discussion_r2254143771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
> @@ -96,4 +96,14 @@ skawarePackages.buildPackage {
> [...]
>      };
> +
> +  # Flatten a command-line that uses lists for
> +  # execline blocks into the quoted block format.
> +  passthru.quoteArgs =
> +    let
> +      f = builtins.foldl' (
> +        acc: arg: acc ++ (if builtins.isList arg then map (_: " ${_}") (f arg) ++ [ "" ] else [ arg ])

Let's give this a descriptive or nondescriptive arg name that doesn't start with an `_`.

```suggestion
        acc: arg: acc ++ (if builtins.isList arg then map (x: " ${x}") (f arg) ++ [ "" ] else [ arg ])
```
