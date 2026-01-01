From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foomatic-filters: fix build with gcc15; modernize
Date: Thu, 01 Jan 2026 12:49:42 +0000
Message-ID: <475888.rc2656337417@nixpkgs.nixlore.dev>
In-Reply-To: <475888.patch.6cee19c60923@nixpkgs.nixlore.dev>
References: <475888@nixpkgs.nixlore.dev> <475888.patch.6cee19c60923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475888#discussion_r2656337417
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foomatic-filters/package.nix b/pkgs/by-name/fo/foomatic-filters/package.nix
> @@ -33,10 +34,14 @@ stdenv.mkDerivation rec {
> [...]
> +    #   process.h:31:45: note: expected 'int (*)(void)' but argument is of type 'int (*)(FILE *, FILE *, void *)'
> +    ./fix-incompatible-pointer-types.patch
>    ];
>  
>    preConfigure = ''
> -    substituteInPlace foomaticrip.c --replace /bin/bash ${stdenv.shell}
> +    substituteInPlace foomaticrip.c \
> +      --replace-fail /bin/bash ${stdenv.shell}

oh this is nit, i didn't knew about `stdenv.shell`
