From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 14:25:26 +0000
Message-ID: <445583.rc2375994338@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2375873722@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2375873722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375994338
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    xorg.libXi
> +    xorg.libX11
> +  ];
> +
> +  buildPhase = ''
> +     runHook preBuild
> +
> +    local flagsArray=("-j $NIX_BUILD_CORES --target x86_64-unknown-linux-gnu --offline --release");

I can just remove ``--target x86_64-unknown-linux-gnu``.
My uneducated guess would be that that should solve the issue, but also make the program a bit slower.
Any other suggestions?
