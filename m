From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 15:36:09 +0000
Message-ID: <431756.rc2270307689@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270307689
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +    isStatic
> +    isMusl
> +    ;
> +
> +  # Target is not included by default because most programs don't care.
> +  # Including it then would cause needless mass rebuilds.
> +  #
> +  # TODO(@Ericson2314): Make [ "build" "host" ] always the default / resolve #87909

- https://github.com/NixOS/nixpkgs/pull/87909

Currently a draft; needs substantial work to integrate into the current world.
