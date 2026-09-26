From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft-edge, msedgedriver: refactor, add darwin support
Date: Sat, 26 Sep 2026 16:14:54 +0000
Message-ID: <565662.rc4111943739@nixpkgs.nixlore.dev>
In-Reply-To: <565662.rc4111851274@nixpkgs.nixlore.dev>
References: <565662@nixpkgs.nixlore.dev> <565662.rc4111851274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565662#discussion_r4111943739
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -152,124 +172,182 @@ let
> [...]
> -    libuuid
> +  ]
> +  ++ lib.optional pulseSupport libpulseaudio
> +  ++ lib.optional libvaSupport libva
> +  ++ [
>      gtk3
>      gtk4
> +  ]

I moved the `gtk` deps to be with the others and also fixed `libgbm`, which was out of alphabetical order. Thank you for the review, I really appreciate you taking the time to check this! :)
