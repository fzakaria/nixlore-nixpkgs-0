From: "GBHU753" <GBHU753@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: add darwin support
Date: Tue, 28 Jul 2026 12:57:49 +0000
Message-ID: <546651.rc3665669205@nixpkgs.nixlore.dev>
In-Reply-To: <546651.rc3665604767@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev> <546651.rc3665604767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651#discussion_r3665669205
X-GitHub-Login: GBHU753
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

Oh okay, I didn't know this. Made the change.
