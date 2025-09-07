From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Sun, 07 Sep 2025 23:48:18 +0000
Message-ID: <441060.rc2328897349@nixpkgs.nixlore.dev>
In-Reply-To: <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
References: <441060@nixpkgs.nixlore.dev> <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441060#discussion_r2328897349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -58,12 +76,12 @@ buildGoModule (finalAttrs: {
> [...]
>  
> -  postPatch = ''
> -    patchShebangs ./web/build.sh
> -  '';
> -
>    preBuild = ''
> -    go generate ./... && ./web/build.sh && cp -r ${finalAttrs.xess}/xess.min.css ./xess
> +    go generate ./...

We should run this after copying the assets into place just to be sure, so that we consult mimic upstream.
