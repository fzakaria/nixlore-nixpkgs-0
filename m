From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Thu, 29 Jan 2026 07:59:40 +0000
Message-ID: <458083.rc2740404975@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2740404975
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +
> +    # Selectively symlink share directories, but filter templates
> +    mkdir -p $out/share
> +    for dir in $out/lib/tuxguitar/share/*; do
> +      if [ "$(basename "$dir")" != "templates" ]; then
> +        ln -s "$dir" $out/share/
> +      fi
> +    done

I built it locally, and I found many directories symlinked this way which I think shouldn't be there, as they pollute `/run/current-system/sw/share`. The only directories I found relevant for `$out/share` are:

```
applications
man
metainfo
mime
pixmaps
```
