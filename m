From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Tue, 11 Nov 2025 21:10:45 +0000
Message-ID: <452963.rc2515835724@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.6c6fc51ae9f6@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.6c6fc51ae9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2515835724
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8569,13 +8588,15 @@ with pkgs;
> [...]
>        soapyremote
>        soapyrtlsdr
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isLinux [
> +      soapybladerf
>        soapyuhd
> -    ];
> +      soapyplutosdr

soapyplutosdr builds on darwin, is it really need to exclude?
