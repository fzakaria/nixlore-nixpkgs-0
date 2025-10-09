From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:04:13 +0000
Message-ID: <450403.rc2417956188@nixpkgs.nixlore.dev>
In-Reply-To: <450403.rc2417936260@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.rc2417936260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417956188
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
> @@ -52,6 +53,21 @@ stdenv.mkDerivation {
> [...]
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/445447
> +  postPatch = ''
> +    substituteInPlace thirdparty/{libADLMIDI,libOPNMIDI}/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required (VERSION 3.2)' \
> +      'cmake_minimum_required (VERSION 3.10)'
> +  '';
> +

Ah, this is for the submodules that you've omitted… Gimme a minute to get into a review shell.

Edit:
https://github.com/Wohlstand/libOPNMIDI/commit/76d36e254c26e998605696113cbf27adc028b391
https://github.com/Wohlstand/libOPNMIDI/commit/35fae96f165266575de81c80cc4814815028db3c
Meh… Too goofy just for a single-line change. Just keep it like this then i guess.
