From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Thu, 30 Oct 2025 11:27:36 +0000
Message-ID: <456260.rc2477688609@nixpkgs.nixlore.dev>
In-Reply-To: <456260.rc2476243931@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev> <456260.rc2476243931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#discussion_r2477688609
X-GitHub-Login: sgrb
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

Decided to restrict to  < 9.12 since this condition is less verbose
