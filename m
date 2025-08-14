From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: also symlink libexec when doing fastCross
Date: Thu, 14 Aug 2025 16:11:44 +0000
Message-ID: <433716.rc2277077567@nixpkgs.nixlore.dev>
In-Reply-To: <433716.rc2277046239@nixpkgs.nixlore.dev>
References: <433716@nixpkgs.nixlore.dev> <433716.rc2277046239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433716#discussion_r2277077567
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -299,8 +299,9 @@ stdenv.mkDerivation (finalAttrs: {
>          runHook preInstall
>  
>          python ./x.py --keep-stage=0 --stage=1 install library/std
> -        mkdir -v $out/bin $doc $man
> +        mkdir -v $out/{bin,libexec} $doc $man
>          ln -s ${rustc.unwrapped}/bin/{rustc,rustdoc} $out/bin
> +        ln -s ${rustc.unwrapped}/libexec/rust-analyzer-proc-macro-srv $out/libexec

sure, why not
