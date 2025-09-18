From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Thu, 18 Sep 2025 14:14:57 +0000
Message-ID: <443964.rc2359540500@nixpkgs.nixlore.dev>
In-Reply-To: <443964.patch.e841187b3f9a@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev> <443964.patch.e841187b3f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#discussion_r2359540500
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -49,7 +88,20 @@ let
>  
>        installPhase = ''
>          mkdir -p $out
> -        cp -R app/{index.html,pkg,static} $out/
> +        cp -R app/{pkg,static} $out/
> +        cp app/index_local.html $out/index.html
> +
> +        rm $out/static/libraries.txt $out/static/fonts/fonts.txt

The easiest way would be to just put an assert on the sha sum of these files, instead of just deleting them.
