From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Mon, 08 Sep 2025 03:41:20 +0000
Message-ID: <441067.rc2329064456@nixpkgs.nixlore.dev>
In-Reply-To: <441067.patch.a9df71108754@nixpkgs.nixlore.dev>
References: <441067@nixpkgs.nixlore.dev> <441067.patch.a9df71108754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441067#discussion_r2329064456
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -58,20 +49,35 @@ buildGoModule (finalAttrs: {
> [...]
>    '';
>  
>    preBuild = ''
> -    go generate ./... && ./web/build.sh && cp -r ${finalAttrs.xess}/xess.min.css ./xess
> +    # do not run when creating go vendor archive
> +    if [[ ! $name =~ go-modules ]]; then
> +      # https://github.com/TecharoHQ/anubis/blob/main/xess/build.sh
> +      npx postcss ./xess/xess.css -o xess.min.css

```suggestion
      npx postcss ./xess/xess.css -o xess/xess.min.css
```
This should be output to the same xess directory, otherwise the styling breaks.
