From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 05:22:51 +0000
Message-ID: <550592.rc3742740876@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.d151ae5788b4@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.d151ae5788b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742740876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
> @@ -33,15 +35,21 @@ mkKdeDerivation {
> [...]
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isFreeBSD) [
> +    libtirpc
>      libxcursor
>    ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isFreeBSD) ''

Could just do a file existence check in bash at this point ig
