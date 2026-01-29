From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: enable darwin build
Date: Thu, 29 Jan 2026 05:47:13 +0000
Message-ID: <484459.rc2740062119@nixpkgs.nixlore.dev>
In-Reply-To: <484459.rc2734795213@nixpkgs.nixlore.dev>
References: <484459@nixpkgs.nixlore.dev> <484459.rc2734795213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484459#discussion_r2740062119
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
> @@ -45,16 +47,16 @@ stdenv.mkDerivation rec {
>    outputs = [
>      "out"
>      "dev"
> -    "layers"
> -  ];
> +  ]
> +  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "layers";

As far as I know the layers aren't terribly important, so I wouldn't stress getting them working so long as upstream is aware there's a problem.
