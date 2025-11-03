From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 03 Nov 2025 04:05:33 +0000
Message-ID: <452963.rc2485268029@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.6c6fc51ae9f6@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.6c6fc51ae9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2485268029
X-GitHub-Login: sikmir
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

Why? https://github.com/NixOS/nixpkgs/blob/a98968acb43d11fc7e79bfa7bcbf480f752193db/pkgs/by-name/li/libiio/package.nix#L109
