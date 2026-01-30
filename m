From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 02:28:26 +0000
Message-ID: <458083.rc2744348199@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2740404975@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2740404975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2744348199
X-GitHub-Login: mio-aotearoa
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

now only link applications man metainfo mime pixmaps
