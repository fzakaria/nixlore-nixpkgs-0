From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] martian-mono: use installFonts, build from source
Date: Tue, 11 Aug 2026 08:48:30 +0000
Message-ID: <547332.rc3756492369@nixpkgs.nixlore.dev>
In-Reply-To: <547332.patch.85363415aec3@nixpkgs.nixlore.dev>
References: <547332@nixpkgs.nixlore.dev> <547332.patch.85363415aec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547332#discussion_r3756492369
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martian-mono/package.nix b/pkgs/by-name/ma/martian-mono/package.nix
> @@ -1,39 +1,55 @@
> [...]
> +    installFonts
> +  ];
>  
> -    runHook postInstall
> +  buildPhase = ''
> +    runHook preBuild
> +    # clean out the prebuilt files
> +    rm -r fonts

Nit: Personally, I would put this in `postPatch`.
