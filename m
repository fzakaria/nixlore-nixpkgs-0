From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Tue, 01 Dec 2026 13:06:16 +0000
Message-ID: <585467.rc4754530617@nixpkgs.nixlore.dev>
In-Reply-To: <585467.rc4718493152@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.rc4718493152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4754530617
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -20,113 +22,105 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    postPatch = ''
> -    substituteInPlace scowl/src/Makefile \
> -        --replace g++ c++
> +    patchShebangs --build combine.py mk-list scowl speller
> +
> +    substituteInPlace speller/Makefile \
> +      --replace-fail '/bin/bash' "$(type -P bash)"

Its patching [`SHELL := /bin/bash`](https://github.com/en-wl/wordlist/blob/v2/speller/Makefile), so patchShebangs won't work. I'll switch to `pkgs.bash`.
