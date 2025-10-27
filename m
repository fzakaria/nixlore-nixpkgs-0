From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 21:46:09 +0000
Message-ID: <455992.rc2467161687@nixpkgs.nixlore.dev>
In-Reply-To: <455992.rc2466333240@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev> <455992.rc2466333240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#discussion_r2467161687
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
> @@ -38,32 +60,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/NixOS/nixpkgs/issues/445447
> +    + ''
> +      substituteInPlace pcre/CMakeLists.txt \
> +        --replace-fail \
> +          "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.5)" \
> +          "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)" \
> +    ''
> +  );

It works, thanks!
