From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 08:48:40 +0000
Message-ID: <458083.rc2745248766@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745248766
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +    # Selectively symlink share directories
> +    mkdir -p $out/share
> +    for name in applications man metainfo mime pixmaps; do
> +      dir=$out/lib/tuxguitar/share/$name
> +      if [ -e "$dir" ]; then
> +        ln -s "$dir" $out/share/
> +      fi
> +    done

2 things:

1. First of all, I don't like how you check `if [ -e "$dir" ]` - you should be sure these directories exist and you should get a build error in case they don't.
2. If you will remove the `[ -e "$dir" ]` check, then there won't be any Bash logic in this loop, and you could replace it with a Nix loop, or perhaps even simpler:

```suggestion
    ln -s $out/lib/tuxguitar/share/{applications,man,metainfo,mime,pixmaps} -t $out/share/
```
