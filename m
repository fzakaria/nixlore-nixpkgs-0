From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 15:57:51 +0000
Message-ID: <431756.rc2270407989@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270407989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +      if isOpenBSD && isStatic then
> +        knownHardeningFlags # Need pie, in fact
> +      else
> +        remove "pie" knownHardeningFlags
> +    );
> +  stdenvHostSuffix = optionalString (hostPlatform != buildPlatform) "-${hostPlatform.config}";
> +  stdenvStaticMarker = optionalString isStatic "-static";
> +  userHook = config.stdenv.userHook or null;

Dates to @edolstra in Dec 2012: https://github.com/NixOS/nixpkgs/commit/cf8daf63120ad

<blockquote>
Add an option `stdenv.userHook` to set a global stdenv setup hook
This allows various applications. It allows users to set global optimisation flags, e.g.

  `stdenv.userHook = ''NIX_CFLAGS_COMPILE+=" -funroll-loops"''`;

But the impetus is as an alternative to issue https://github.com/NixOS/nixpkgs/pull/229, allowing impure `stdenv` setup for people who want to use `distcc`:

  `stdenv.userHook = "source /my/impure/setup-script.sh"`;

This is probably a bad idea, but at least now it's a bad idea in people's configuration and not in Nixpkgs. :-)
</blockquote>

I suspect based on [a quick GitHub search](https://github.com/search?q=userHook+language%3ANix&type=code&ref=advsearch) this remains little used and a bad idea to this day.

I support removing it.
