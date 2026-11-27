From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 10:59:41 +0000
Message-ID: <585467.rc4718551626@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718551626
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -20,113 +22,105 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postBuild = lib.optionalString (singleWordlist == null) ''
> -    (
> -    cd scowl/speller
> -    make aspell
> -    make hunspell
> -    )
> +    make -C speller hunspell
>    '';

Not blocking: given you're rewriting this anyway, I'd prefer it to use the full set of flags to `make` that get used in the main build phase.

The packaging code for `git` does this:
 https://github.com/NixOS/nixpkgs/blob/5044bce148509fe3a8fd0160943686d8770865a1/pkgs/by-name/gi/git/package.nix#L279-L309

I'd be entirely happy with a different implementation that achieves the same thing, but I think having the flags is a good plan.
