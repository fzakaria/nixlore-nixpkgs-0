From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Thu, 30 Oct 2025 03:05:24 +0000
Message-ID: <456260.rc2476274384@nixpkgs.nixlore.dev>
In-Reply-To: <456260.rc2476243931@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev> <456260.rc2476243931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#discussion_r2476274384
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -859,6 +859,12 @@ stdenv.mkDerivation (
> [...]
>        "windres command" "${toolPath "windres" installCC}"
>      ''
> +    + lib.optionalString stdenv.targetPlatform.isGhcjs ''
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP command" "${toolPath "cc" installCC}"
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP flags" "-E"
> +    ''

My thinking is that having it apply only on `< 9.12` makes it easier to remove when no longer needed, but that depends on whether 9.12 really doesn't need it.
What other packages besides ghcjs-base are worth double-checking on?
