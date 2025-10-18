From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 00:38:10 +0000
Message-ID: <452963.rc2441481449@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2441481449
X-GitHub-Login: rafaelrc7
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

Why comment this and the other `dab_decoder` related stuff? I understand it is broken, but shouldn't keeping `false` as default enough? If not, then why not just remove it?
