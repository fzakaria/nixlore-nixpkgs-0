From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 03 Nov 2025 07:28:01 +0000
Message-ID: <452963.rc2485540602@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2485268029@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2485268029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2485540602
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8588,13 +8588,16 @@ with pkgs;
> [...]
> -      soapybladerf
>        soapyhackrf
> -      soapyplutosdr
>        soapyremote
>        soapyrtlsdr
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isLinux [
> +      # Requires libiio, only available on Linux

Well, because when I opened the PR `libiio` was not building on darwin, and now it is. In each case the comment is misleading, but `soapybladerf` doesn't build in darwin.
