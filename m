From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 07:57:27 +0000
Message-ID: <452306.rc2459224063@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2456148092@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2456148092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2459224063
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -568,10 +568,15 @@ stdenvNoCC.mkDerivation {
> [...]
>    + optionalString cc.langFortran or false ''
> +      if [ -e $ccPath/${targetPrefix}gfortran ]; then
>      wrap ${targetPrefix}gfortran $wrapper $ccPath/${targetPrefix}gfortran
>      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
>      ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
>      export named_fc=${targetPrefix}gfortran
> +      elif [ -e $ccPath/flang ]; then
> +        wrap ${targetPrefix}flang $wrapper $ccPath/flang

I think fc coud be a good name.
