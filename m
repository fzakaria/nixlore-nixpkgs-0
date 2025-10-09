From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp-with-plugins: list plugins in description
Date: Thu, 09 Oct 2025 14:56:47 +0000
Message-ID: <443772.rc2417073013@nixpkgs.nixlore.dev>
In-Reply-To: <443772.rc2366504845@nixpkgs.nixlore.dev>
References: <443772@nixpkgs.nixlore.dev> <443772.rc2366504845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443772#discussion_r2417073013
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
> @@ -43,5 +43,9 @@ symlinkJoin {
> [...]
>    '';
>  
> -  inherit (gimp) meta;
> +  meta = gimp.meta // {
> +    description = "${gimp.meta.description} with plugins: ${
> +      lib.concatMapStringsSep ", " (p: p.pname) selectedPlugins
> +    }";
> +  };

Thanks, that does look like a better place for it.
