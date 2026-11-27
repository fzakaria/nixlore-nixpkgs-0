From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 10:53:39 +0000
Message-ID: <585467.rc4718493152@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718493152
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -20,113 +22,105 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    postPatch = ''
> -    substituteInPlace scowl/src/Makefile \
> -        --replace g++ c++
> +    patchShebangs --build combine.py mk-list scowl speller
> +
> +    substituteInPlace speller/Makefile \
> +      --replace-fail '/bin/bash' "$(type -P bash)"

This should use `patchShebangs` or have a comment about why that's not possible. I'm also very dubious of using `type -P bash` rather than using `pkgs.bash` or `pkgs.runtimeShell` or whatever.
