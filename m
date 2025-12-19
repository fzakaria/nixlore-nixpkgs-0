From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Fri, 19 Dec 2025 17:38:41 +0000
Message-ID: <470797.rc2635824102@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc2617634188@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc2617634188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2635824102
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

That's autotools magic. `--without-foo` is the same as `--with-foo=no`
