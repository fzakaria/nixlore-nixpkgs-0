From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Tue, 01 Dec 2026 12:58:59 +0000
Message-ID: <585467.rc4754443001@nixpkgs.nixlore.dev>
In-Reply-To: <585467.rc4718654650@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.rc4718654650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4754443001
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -118,7 +118,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        (mkLicense {
> +          shortName = "scowl-au";
> +          fullName = "SCOWL Australian English License (Titze)";
> +          url = "https://github.com/en-wl/wordlist/blob/rel-${finalAttrs.version}/Copyright";
> +        })
> +        advancedCrypticsDictionary
> +        # hunspell dictionaries
> +        bsdMarkModifications

This license is from esdb itself: it puts this license on the .aff files: https://github.com/en-wl/wordlist/blob/v2/speller/Copyright.sh

The hunspell package includes copyleft scripts which shouldn't be listed here, so `hunspell.meta.license` isn't the right choice.
