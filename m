From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 1.4.3 -> 1.5.2
Date: Mon, 15 Jun 2026 09:42:27 +0000
Message-ID: <525764.rc3412481367@nixpkgs.nixlore.dev>
In-Reply-To: <525764.rc3383948451@nixpkgs.nixlore.dev>
References: <525764@nixpkgs.nixlore.dev> <525764.rc3383948451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525764#discussion_r3412481367
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
> @@ -67,11 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-DCVD_CERTS_DIRECTORY=${placeholder "out"}/share/clamav/certs"
>    ];
>  
> -  # Seems to only fail on x86_64-darwin with sandboxing
> -  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
> -  __darwinAllowLocalNetworking = true;
> +  # Fails on darwin with sandboxing
> +  doCheck = !(stdenv.hostPlatform.isDarwin);

Checks build fine on my `x86_64-darwin` machine with sandboxing disabled.
https://github.com/user-attachments/assets/fd8428a5-3235-496c-bac7-7998923a8575
