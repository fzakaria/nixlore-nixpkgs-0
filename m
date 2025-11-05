From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:00:03 +0000
Message-ID: <458083.rc2493981536@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493196689@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493196689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2493981536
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

> the makefile change might be nix on darwin specific too. For nix on darwin there is only clang toolchain and there is no g++. For the build enviornment of upstream there is g++

Hmm maybe using an environment variable there could work?
