From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft-edge, msedgedriver: refactor, add darwin support
Date: Sat, 26 Sep 2026 15:49:39 +0000
Message-ID: <565662.rc4111876009@nixpkgs.nixlore.dev>
In-Reply-To: <565662.rc4111851274@nixpkgs.nixlore.dev>
References: <565662@nixpkgs.nixlore.dev> <565662.rc4111851274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565662#discussion_r4111876009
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

I'm also unsure why it's separated like that in the `google-chrome` [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix) , but when in doubt, I followed the same overall organization as `google-chrome`. If there is no clear benefit I'd prefer to keep it with the others deps.
