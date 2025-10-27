From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Mon, 27 Oct 2025 15:57:53 +0000
Message-ID: <455994.rc2466220951@nixpkgs.nixlore.dev>
In-Reply-To: <455994.rc2465806037@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev> <455994.rc2465806037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#discussion_r2466220951
X-GitHub-Login: ShamrockLee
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

This will inevitably change the semantics and break edge cases where people try to pass/override `pname = ""` or `version = ""` to stop them from being passed. (I cannot imagine any real-world usage of such scenario, but mention it here just in case.)

Should this go through some kind of deprecation process or should we just do it and see the CI result?
