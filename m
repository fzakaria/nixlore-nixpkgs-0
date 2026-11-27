From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 11:10:51 +0000
Message-ID: <585467.rc4718654650@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718654650
X-GitHub-Login: me-and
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

Since we're using the hunspell package to get the hunspell dictionaries, I'd rather use `hunspell.meta.license`, so it's absolutely clear where the license obligation is coming from.
