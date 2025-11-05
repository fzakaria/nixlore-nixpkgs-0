From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 07:45:30 +0000
Message-ID: <458083.rc2493369019@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493196689@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493196689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2493369019
X-GitHub-Login: mio-aotearoa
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

the patch on `#include` might be nixos or nix on darwin specific. The makefile patch might be upstreamed. I will remove the condition on patches.
