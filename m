From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Thu, 30 Oct 2025 11:34:02 +0000
Message-ID: <456260.rc2477720680@nixpkgs.nixlore.dev>
In-Reply-To: <456260.rc2476243931@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev> <456260.rc2476243931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#discussion_r2477720680
X-GitHub-Login: sternenseemann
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

This suggests that there was some kind of fix to 9.12. It's probably better to apply the relevant patch if possible rather than adding an ad hoc workaround.
