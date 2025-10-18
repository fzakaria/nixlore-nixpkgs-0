From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 08:47:55 +0000
Message-ID: <452963.rc2441845714@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2441481449@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2441481449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2441845714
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

For book-keeping and documentation purposes. Crossing the:

- available options upstream
- the ones present here

and fixing the ones that should and should not be in this list is quite some work. LLMs are increasingly good at this, however they still require an operator to feed the right context into them.

If I were to come to this derivation, made by someone else, and ask myself "oh, why isn't there the DAB decoder option? Let me add it", I'd be spending some time for a bitter reward (the software simply doesn't build).

Instead, with the comment, whoever is going to update/maintain this package, or simply wishing to get the DAB decoder, can check if there's been any update and take the most appropriate action.

At the end it's just a matter of preference.
