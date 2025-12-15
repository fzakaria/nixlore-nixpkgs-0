From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:30:10 +0000
Message-ID: <470797.rc2617634188@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617634188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -120,6 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals withEspeak [
>      "--with-espeak-ng"
>    ]
> +  ++ lib.optionals withFlite [
> +    "--with-flite"

These features all use feature detection so they are not strictly necessary. Though, I think they are a good idea to make sure all required dependencies are present.

It might be less verbose to switch to `inherit (lib) withFeature` and unconditional `(withFeature withFlite "flite")`. As a benefit, the feature will not be auto-enabled when the feature is disabled, if its dependency prerequisites are accidentally added.

Perhaps change the existing ones in a preceding commit?

Also please include the option name in the commit message.
