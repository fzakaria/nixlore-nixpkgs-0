From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Mon, 27 Oct 2025 16:21:27 +0000
Message-ID: <455994.rc2466296003@nixpkgs.nixlore.dev>
In-Reply-To: <455994.rc2465806037@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev> <455994.rc2465806037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#discussion_r2466296003
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -53,6 +53,28 @@ let
> [...]
> +  constructDrv = stdenvNoCC.mkDerivation;
> +
> +  excludeDrvArgNames = [
> +    # Passed via passthru
> +    "url"
> +
> +    # Name-related attributes
> +    # TODO(@ShamrockLee): Pass them.

> should we just do it and see the CI result?

I bias towards just doing it and seeing the CI result. The existing behavior doesn't seem to be engineered but rather accidental.
