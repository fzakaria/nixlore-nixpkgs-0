From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: Only test package on x86_64-linux
Date: Thu, 04 Dec 2025 00:11:34 +0000
Message-ID: <467235.rc2586990285@nixpkgs.nixlore.dev>
In-Reply-To: <467235.rc2584975049@nixpkgs.nixlore.dev>
References: <467235@nixpkgs.nixlore.dev> <467235.rc2584975049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467235#discussion_r2586990285
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
> @@ -244,7 +244,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ./update-ui_builder.sh
>    ];
>  
> -  passthru.tests = lib.optionalAttrs (stdenv.hostPlatform.isLinux) nixosTests.windmill;
> +  passthru.tests = lib.optionalAttrs (
> +    # Only ofborg platform x86_64-linux has enough performance for stable/valid test results.
> +    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64

I completely agree with your point, this is not perfect at all. I think with the comment there is enough background to enable this for aarch64 should someone want to run the tests on it before we have a better implementation.
