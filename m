From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-calculator: 0.1.1 -> 0.2.0
Date: Wed, 26 Nov 2025 16:10:21 +0000
Message-ID: <462892.rc2565611575@nixpkgs.nixlore.dev>
In-Reply-To: <462892.patch.cfec04fa0fec@nixpkgs.nixlore.dev>
References: <462892@nixpkgs.nixlore.dev> <462892.patch.cfec04fa0fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462892#discussion_r2565611575
X-GitHub-Login: HeitorAugustoLN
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

Use `libcosmicAppWrapperArgs` instead

https://github.com/NixOS/nixpkgs/blob/1784a21cd73acf80d078b279267104c29b2ffb5f/doc/languages-frameworks/cosmic.section.md?plain=1#L104-L106
