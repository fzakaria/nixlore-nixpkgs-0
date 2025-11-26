From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-calculator: 0.1.1 -> 0.2.0
Date: Wed, 26 Nov 2025 16:22:06 +0000
Message-ID: <462892.rc2565648298@nixpkgs.nixlore.dev>
In-Reply-To: <462892.rc2565611575@nixpkgs.nixlore.dev>
References: <462892@nixpkgs.nixlore.dev> <462892.rc2565611575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462892#discussion_r2565648298
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
> @@ -41,6 +52,11 @@ rustPlatform.buildRustPackage rec {
>      "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-calculator"
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/cosmic-ext-calculator \
> +      --prefix PATH : ${lib.makeBinPath [ libqalculate ]}
> +  '';
> +

Changed. Thanks for linking the doc!
