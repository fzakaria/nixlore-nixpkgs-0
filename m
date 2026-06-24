From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rns,lxmf: simplfify
Date: Wed, 24 Jun 2026 21:09:23 +0000
Message-ID: <535074.rc3470330372@nixpkgs.nixlore.dev>
In-Reply-To: <535074.patch.a6371bc18508@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev> <535074.patch.a6371bc18508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074#discussion_r3470330372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
> @@ -25,22 +24,19 @@ buildPythonPackage (finalAttrs: {
> [...]
> -  ];
> +  buildInputs = [ rns ];
>  
>    dependencies = [
>      qrcode
> -  ]
> -  ++ lib.optionals propagateRns [
> -    rns

Removing rns from dependendencies is a bad idea. The only reason lxst, nomadnet, and sideband still work is that they explicitly depend on rns.
