From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kornia-rs: 0.1.2 -> 0.1.9
Date: Fri, 29 Aug 2025 14:49:24 +0000
Message-ID: <437771.rc2310383660@nixpkgs.nixlore.dev>
In-Reply-To: <437771.patch.82e6a40c732a@nixpkgs.nixlore.dev>
References: <437771@nixpkgs.nixlore.dev> <437771.patch.82e6a40c732a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437771#discussion_r2310383660
X-GitHub-Login: LunNova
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

Submit this file as an upstream PR and apply the diff here so we don't bloat nixpkgs with the lock file?
