From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: substituteInPlace replace with replace-fail
Date: Tue, 14 Jul 2026 23:05:29 +0000
Message-ID: <541984.rc3583220760@nixpkgs.nixlore.dev>
In-Reply-To: <541984.patch.0a042e7459eb@nixpkgs.nixlore.dev>
References: <541984@nixpkgs.nixlore.dev> <541984.patch.0a042e7459eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541984#discussion_r3583220760
X-GitHub-Login: Sigmanificient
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

can we use `lib.getDev` instead of `.dev` ? :D
