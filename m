From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sun, 19 Oct 2025 17:37:19 +0000
Message-ID: <452963.rc2443412021@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2443412021
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -125,25 +136,31 @@ stdenv.mkDerivation rec {
>      uhd
>      boost
>    ]
> -  ++ lib.optional audio_sink rtaudio
> +  ++ lib.optional (audio_source || audio_sink) rtaudio
>    ++ lib.optional portaudio_sink portaudio
> +  # ++ lib.optional (dab_decoder || m17_decoder) codec2;
>    ++ lib.optional m17_decoder codec2;

I think you forgot to exchange those lines. Nothing critical, as we discussed before, dab is broken, but uncommenting should keep it consistent.

```suggestion
  ++ lib.optional (dab_decoder || m17_decoder) codec2;
```
