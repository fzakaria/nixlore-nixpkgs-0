From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Wed, 18 Mar 2026 21:50:46 +0000
Message-ID: <491173.rc2956442390@nixpkgs.nixlore.dev>
In-Reply-To: <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev> <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#discussion_r2956442390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvz-portable/package.nix b/pkgs/by-name/pv/pvz-portable/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      dir="$(find -type f -name main.pak -printf %h -execdir test -d properties \; | head -n 1)"
> +      if [[ -z "$dir" ]]; then
> +        echo "main.pak and properties not found in $src"
> +        exit 1
> +      fi
> +
> +      mkdir -p ${phome}
> +      cp -ar "$dir"/{main.pak,properties} ${phome}

```suggestion
      mkdir -p $out/share/pvz-portable
      cp -ar "$dir"/{main.pak,properties} $out/share/pvz-portable
```
