From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: skip failing tests on x86_64-darwin
Date: Tue, 28 Oct 2025 22:50:13 +0000
Message-ID: <455863.rc2471263361@nixpkgs.nixlore.dev>
In-Reply-To: <455863.patch.f24f3e939e75@nixpkgs.nixlore.dev>
References: <455863@nixpkgs.nixlore.dev> <455863.patch.f24f3e939e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455863#discussion_r2471263361
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
> @@ -46,6 +47,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    checkFlags = [
>      # Makes a network request
>      "--skip=tests::echo::echo_dict"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +    # Snapshot tests fail because a warning is shown on stdout
> +    # warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:

Is this actually relevant? Maybe we should use the baseline build.
