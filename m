From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: add darwin support
Date: Tue, 28 Jul 2026 12:48:11 +0000
Message-ID: <546651.rc3665604767@nixpkgs.nixlore.dev>
In-Reply-To: <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev> <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651#discussion_r3665604767
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -60,22 +77,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      wayland
> -    libxml2
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk
> +    qt6.qtdeclarative
> +    qt6.qtimageformats
> +    qt6.qtshadertools

errr. actually. these three can be added on linux too, i think. not super familiar with the details of how we package Qt things in Nixpkgs, but i think we get them propagated from other things and there's nothing Darwin-specific about them. e.g. `<vicinae store path>/libexec/vicinae/.vicinae-server-wrapped` links to qtdeclarative on my system.
