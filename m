From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: use upstream makefile, install default config
Date: Fri, 26 Dec 2025 09:34:36 +0000
Message-ID: <474196.rc2647907890@nixpkgs.nixlore.dev>
In-Reply-To: <474196.patch.543d38cdf109@nixpkgs.nixlore.dev>
References: <474196@nixpkgs.nixlore.dev> <474196.patch.543d38cdf109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474196#discussion_r2647907890
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -16,25 +17,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> 
>    dontPatchShebangs = true;
>    postFixup = ''
> +    # use dash posix sh implementation as recommended by upstream
>      substituteInPlace $out/bin/xdg-terminal-exec \
>        --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'

`buildInputs = [ dash ];` and `strictDeps = true`
