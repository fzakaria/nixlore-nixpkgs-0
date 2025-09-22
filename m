From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp-with-plugins: list plugins in description
Date: Mon, 22 Sep 2025 01:33:07 +0000
Message-ID: <443772.rc2366504845@nixpkgs.nixlore.dev>
In-Reply-To: <443772.patch.7c0bf924603e@nixpkgs.nixlore.dev>
References: <443772@nixpkgs.nixlore.dev> <443772.patch.7c0bf924603e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443772#discussion_r2366504845
X-GitHub-Login: mdaniels5757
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

May be too long for the one-line description? How about (haven't tried to build/eval with it):
```suggestion
  meta = gimp.meta // {
    description = "${gimp.meta.description} with plugins";
    longDescription = "Includes the following plugins: ${
      lib.concatMapStringsSep ", " (p: p.pname) selectedPlugins
    }.";
  };
```
