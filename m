From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golazo: derivation improvements
Date: Mon, 15 Jun 2026 00:02:25 +0000
Message-ID: <530925.rc3410474940@nixpkgs.nixlore.dev>
In-Reply-To: <530925.rc3410360031@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev> <530925.rc3410360031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925#discussion_r3410474940
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
> @@ -19,20 +20,36 @@ buildGoModule (finalAttrs: {
> [...]
>    ];
>  
> -  __structuredAttrs = true;
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall =
> +    if stdenv.hostPlatform.isLinux then
> +      ''

I also now applied this suggestion (https://github.com/NixOS/nixpkgs/pull/530925/changes/4942acfc1929a800714a84a61e5a9b98258fc96b).
