From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: Only test package on x86_64-linux
Date: Wed, 03 Dec 2025 12:45:32 +0000
Message-ID: <467235.rc2584975049@nixpkgs.nixlore.dev>
In-Reply-To: <467235.patch.3b91103cf1e5@nixpkgs.nixlore.dev>
References: <467235@nixpkgs.nixlore.dev> <467235.patch.3b91103cf1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467235#discussion_r2584975049
X-GitHub-Login: Aleksanaa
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

The reason I say this is not correct enough, is this way of writing essentially ignores the test on hydra, and nixpkgs-review for potential reviewers who want to run nixos test on aarch64-linux, just because aarch64-linux ofborg runner isn't performant or stable enough.
