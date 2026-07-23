From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 16:48:13 +0000
Message-ID: <540488.rc3639859994@nixpkgs.nixlore.dev>
In-Reply-To: <540488.rc3639150694@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.rc3639150694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639859994
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -201,41 +249,41 @@ stdenv.mkDerivation {
> [...]
>  
>        # Fix path to bash in $BINARYWRAPPER
>        substituteInPlace $BINARYWRAPPER \
>            --replace-fail /bin/bash ${stdenv.shell} \
>            --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
>  
> -      ln -sf $BINARYWRAPPER $out/bin/brave
> +      ln -sf $BINARYWRAPPER $out/bin/${pname}

using `${pname}` which resolves to the same value.
