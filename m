From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Tue, 16 Dec 2025 01:17:52 +0000
Message-ID: <470797.rc2621373804@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc2617634188@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc2617634188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2621373804
X-GitHub-Login: pinage404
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

I didn't knew the `lib.withFeature` function

Looking in the source, i only find `--with-flite`
https://github.com/brailcom/speechd/blob/fbdb6b0bf25e1ec105d5d76e8fcd8a118e97c582/configure.ac#L241
AFAIU, we can pass `--with-flite`, `--with-flite=yes` or `--with-flite=no`
But i don't see `--without-flite`

I don't understand how it works but it seems to work
