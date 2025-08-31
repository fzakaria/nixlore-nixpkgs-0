From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: add requests socks support
Date: Sun, 31 Aug 2025 16:02:41 +0000
Message-ID: <438535.rc2312526477@nixpkgs.nixlore.dev>
In-Reply-To: <438535.patch.62b3542ad412@nixpkgs.nixlore.dev>
References: <438535@nixpkgs.nixlore.dev> <438535.patch.62b3542ad412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438535#discussion_r2312526477
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -22,9 +22,12 @@ let
> [...]
> -      requests
> -    ];
> +    libraries =
> +      with python3Packages;
> +      [
> +        requests
> +      ]
> +      ++ requests.optional-dependencies.socks;

Please also add a comment!
