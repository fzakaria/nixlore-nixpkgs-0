From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Tue, 10 Feb 2026 05:38:43 +0000
Message-ID: <488767.rc2785904986@nixpkgs.nixlore.dev>
In-Reply-To: <488767.patch.b9ddc3f89784@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev> <488767.patch.b9ddc3f89784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#discussion_r2785904986
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -38,12 +38,18 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> +    python.pkgs.numpy
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      python.pkgs.qt6.darwinVersionInputs
>    ];
>  
> -  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
> +  propagatedBuildInputs = [ python.pkgs.numpy ];

Same here.
