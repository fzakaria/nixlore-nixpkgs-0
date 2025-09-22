From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: fix build, sync python dependencies
Date: Mon, 22 Sep 2025 10:03:01 +0000
Message-ID: <444355.rc2367397284@nixpkgs.nixlore.dev>
In-Reply-To: <444355.patch.d003590ac984@nixpkgs.nixlore.dev>
References: <444355@nixpkgs.nixlore.dev> <444355.patch.d003590ac984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444355#discussion_r2367397284
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
> @@ -35,32 +35,37 @@ buildPythonApplication rec {
>        --replace-fail /usr/share "$out/share"
>    '';
>  
> -  build-system = [
> -    setuptools-scm
> -  ]
> -  ++ lib.optional withManpage sphinx;
> +  buildInputs = [ file ];

I can build & run alot without it. Why the addition ?
