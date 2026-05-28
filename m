From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv.mkDerivation: cache as much as possible in bootstrapping
Date: Thu, 28 May 2026 21:41:05 +0000
Message-ID: <525312.rc3320831928@nixpkgs.nixlore.dev>
In-Reply-To: <525312.patch.c546655fb0fc@nixpkgs.nixlore.dev>
References: <525312@nixpkgs.nixlore.dev> <525312.patch.c546655fb0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525312#discussion_r3320831928
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -52,17 +49,163 @@ let
> [...]
> +    # would make it fixed-output.
> +    "outputHashAlgo"
> +    "outputHash"
> +    "outputHashMode"
> +
> +    # inputDerivation produces the inputs; not the outputs, so any
> +    # restrictions on what used to be the outputs don't serve a purpose
> +    # anymore.

These should linewrap to 100, I think
