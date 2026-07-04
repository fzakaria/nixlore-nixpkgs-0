From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Sat, 04 Jul 2026 11:53:00 +0000
Message-ID: <535046.rc3523144614@nixpkgs.nixlore.dev>
In-Reply-To: <535046.rc3523041513@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev> <535046.rc3523041513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#discussion_r3523144614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -113,11 +111,21 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> [...]
>      sentencepiece
>      unidecode
> +    librosa
> +    requests
> +    soundfile
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    fairseq

Indeed, that's a mistake. I opened https://github.com/NixOS/nixpkgs/pull/538349.
