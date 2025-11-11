From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Tue, 11 Nov 2025 21:09:28 +0000
Message-ID: <452963.rc2515831298@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2515827057@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2515827057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2515831298
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8569,13 +8588,15 @@ with pkgs;
> [...]
> -      soapybladerf
>        soapyhackrf
> -      soapyplutosdr
>        soapyremote
>        soapyrtlsdr
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isLinux [
> +      soapybladerf

Should this be part of this PR? Happy to open a separate one for that.
