From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: use `getBin Agda` instead of `Agda.bin`
Date: Wed, 16 Jul 2025 15:39:05 +0000
Message-ID: <425820.rc2210802226@nixpkgs.nixlore.dev>
In-Reply-To: <425820.patch.4d3c5d0dc321@nixpkgs.nixlore.dev>
References: <425820@nixpkgs.nixlore.dev> <425820.patch.4d3c5d0dc321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425820#discussion_r2210802226
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -65,10 +65,10 @@ let
>        }
>        ''
>          mkdir -p $out/bin
> -        makeWrapper ${Agda.bin}/bin/agda $out/bin/agda \
> +        makeWrapper ${lib.getBin Agda}/bin/agda $out/bin/agda \

You'd think it'd be something like this:

```suggestion
        makeWrapper ${lib.getExe (lib.getBin Agda)} $out/bin/agda \
```

But that doesn't work:

```
evaluation warning: getExe: Package "Agda-2.7.0.1" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
"/nix/store/vy33rvx9i9md876ddag29a9b2vsk2ha6-agdaWithPackages-2.7.0.1/bin/agdaWithPackages"
```

So what you have is correct.
