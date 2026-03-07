From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:48:11 +0000
Message-ID: <486785.rc2900634744@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900634744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -74,59 +74,48 @@ let
> [...]
> +      ''
> +        runPhase unpackPhase
> +        export HOME=$TMPDIR/home
> +        mkdir $out
> +        for p in $(find -name package-lock.json)
> +        do (
> +          echo "Prefetching $p"
> +          ${prefetch-npm-deps}/bin/prefetch-npm-deps "$p" "$out/$(dirname $p)"

```suggestion
          prefetch-npm-deps "$p" "$out/$(dirname $p)"
```
