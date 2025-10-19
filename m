From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sun, 19 Oct 2025 07:25:19 +0000
Message-ID: <452963.rc2442802420@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2441481449@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2441481449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2442802420
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -15,82 +15,88 @@
> [...]
>    portaudio_sink ? false,
>    portaudio,
> -
>    # Decoders
> +  atv_decoder ? true,
> +
> +  # https://github.com/AlexandreRouma/SDRPlusPlus/issues/1511
> +  # , dab_decoder ? false

Thanks for the suggestion, @rafaelrc7 :) I didn't consider `meta.broken`. Let me add it. I was thinking about using either assert or giving some warning, but those are even harder to override without changing the source.
