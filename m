From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prrte,pmix: 3.0.13 -> 4.1.0, 5.0.10 -> 6.1.0
Date: Sun, 05 Apr 2026 13:24:44 +0000
Message-ID: <506779.rc3036861921@nixpkgs.nixlore.dev>
In-Reply-To: <506779.patch.41463fdd025f@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev> <506779.patch.41463fdd025f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779#discussion_r3036861921
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
> @@ -46,10 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    preConfigure = ''
>      ./autogen.pl
> +    patchShebangs ./src/util/prte-convert-help.py

Is this a build time required script? The fact it is in `src/` suggests it may be intended for the host. Maybe we can use `--build` to be more explicit.
