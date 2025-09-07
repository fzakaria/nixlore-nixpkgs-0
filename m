From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Sun, 07 Sep 2025 23:47:34 +0000
Message-ID: <441060.rc2328897064@nixpkgs.nixlore.dev>
In-Reply-To: <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
References: <441060@nixpkgs.nixlore.dev> <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441060#discussion_r2328897064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -58,12 +76,12 @@ buildGoModule (finalAttrs: {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ "-extldflags=-static" ];
>  
> -  postPatch = ''
> -    patchShebangs ./web/build.sh
> -  '';
> -
>    preBuild = ''

I think we technically run this in the go vendoring phase which is not great for long term reproducibility and it only works because we patch out the one go generate command.

I do not have a better idea than checking $name for containing go-module. See my Ani is PR for a complete code example.
