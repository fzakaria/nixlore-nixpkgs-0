From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: substituteInPlace replace with replace-fail
Date: Wed, 15 Jul 2026 05:54:14 +0000
Message-ID: <541984.rc3584800854@nixpkgs.nixlore.dev>
In-Reply-To: <541984.rc3583220760@nixpkgs.nixlore.dev>
References: <541984@nixpkgs.nixlore.dev> <541984.rc3583220760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541984#discussion_r3584800854
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle/package.nix b/pkgs/by-name/so/souffle/package.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postFixup = ''
>      substituteInPlace "$out/bin/souffle-compile.py" \
> -        --replace "-IPLACEHOLDER_FOR_INCLUDES_THAT_ARE_SET_BY_NIXPKGS" \
> +        --replace-fail "-IPLACEHOLDER_FOR_INCLUDES_THAT_ARE_SET_BY_NIXPKGS" \
>                    "-I${ncurses.dev}/include -I${zlib.dev}/include -I${sqlite.dev}/include -I${libffi.dev}/include -I$out/include"

TIL That's a thing, and should I make it on the same commit or on a separate one?, I guess if same commit it'd be `souffle: Various improvements`?
