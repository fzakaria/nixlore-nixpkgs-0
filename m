From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] adms: fix build with c23
Date: Mon, 29 Dec 2025 09:19:46 +0000
Message-ID: <474585.rc2650529454@nixpkgs.nixlore.dev>
In-Reply-To: <474585.patch.ce3a119360d9@nixpkgs.nixlore.dev>
References: <474585@nixpkgs.nixlore.dev> <474585.patch.ce3a119360d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474585#discussion_r2650529454
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adms/package.nix b/pkgs/by-name/ad/adms/package.nix
> @@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0i37c9k6q1iglmzp9736rrgsnx7sw8xn3djqbbjw29zsyl3pf62c";
>    };
>  
> +  # fix build with c23
> +  #   admsXml.c:645:8: error: too many arguments to function 'verilogaparse'; expected 0, have 1
> +  postPatch = ''
> +    substituteInPlace admsXml/admsXml.c \
> +      --replace-fail 'verilogaparse(root())' 'verilogaparse()'

Not very sure how to ensure this is right...
