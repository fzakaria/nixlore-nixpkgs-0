From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-news: init at 0.3.0
Date: Tue, 20 Jan 2026 22:31:03 +0000
Message-ID: <482092.rc2710302264@nixpkgs.nixlore.dev>
In-Reply-To: <482092.patch.4318331c6311@nixpkgs.nixlore.dev>
References: <482092@nixpkgs.nixlore.dev> <482092.patch.4318331c6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482092#discussion_r2710302264
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-news/package.nix b/pkgs/by-name/gh/gh-news/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

`darwin.apple_sdk.frameworks` has been removed (I think for quite a while now), they are now available by default on darwin.

Were you using an old nixpkgs revision when writing this package?
