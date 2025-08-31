From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kornia-rs: 0.1.2 -> 0.1.9
Date: Sun, 31 Aug 2025 02:36:06 +0000
Message-ID: <437771.rc2312192314@nixpkgs.nixlore.dev>
In-Reply-To: <437771.rc2310383660@nixpkgs.nixlore.dev>
References: <437771@nixpkgs.nixlore.dev> <437771.rc2310383660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437771#discussion_r2312192314
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kornia-rs/default.nix b/pkgs/development/python-modules/kornia-rs/default.nix
> @@ -30,20 +30,25 @@ buildPythonPackage rec {
>  
>    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
>  
> -  cargoRoot = "py-kornia";
> +  postUnpack = ''
> +    cp -v ${./Cargo.lock} source/${cargoRoot}/Cargo.lock

upstream might do it: https://github.com/kornia/kornia-rs/pull/97#issuecomment-3226515989
