From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 1.4.3 -> 1.5.2
Date: Mon, 15 Jun 2026 10:21:33 +0000
Message-ID: <525764.rc3412714744@nixpkgs.nixlore.dev>
In-Reply-To: <525764.rc3383948451@nixpkgs.nixlore.dev>
References: <525764@nixpkgs.nixlore.dev> <525764.rc3383948451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525764#discussion_r3412714744
X-GitHub-Login: eveeifyeve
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

@Hythera This is still a good to leave this as it is, because some people do use sandboxing on MacOS.


NOTE: I am trying to be one of those users*
