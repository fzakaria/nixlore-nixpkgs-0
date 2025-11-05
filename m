From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:50:11 +0000
Message-ID: <458083.rc2494135676@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493196689@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493196689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494135676
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
>    };
>  
> +  patches = [
> +    ./fix-lv2-include.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./fix-audiounit-makefile.patch
> +  ];

I meant to use the environment variable in the make file (and thus modify the patch), and upstream should be able to incorporate a patch that modifies the make file to use an environment variable that will work on both Linux & OSX.
