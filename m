From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] typst: 0.14.2 -> 0.15.0
Date: Mon, 15 Jun 2026 18:38:55 +0000
Message-ID: <532044.rc3415738396@nixpkgs.nixlore.dev>
In-Reply-To: <532044.rc3415656537@nixpkgs.nixlore.dev>
References: <532044@nixpkgs.nixlore.dev> <532044.rc3415656537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532044#discussion_r3415738396
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -51,9 +51,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      substituteInPlace tests/src/args.rs --replace-fail \
>        'num_threads' \
>        'test_threads'
> -    substituteInPlace crates/typst-cli/build.rs --replace-fail \
> -      '"cargo:rustc-env=TYPST_COMMIT_SHA={}", typst_commit_sha()' \
> -      "\"cargo:rustc-env=TYPST_COMMIT_SHA={}\", \"$(cat COMMIT | cut -c1-8)\""
> +
> +    export TYPST_COMMIT_SHA="$(cat COMMIT | cut -c1-8)"

I prefer the env var export as that means we are using the interface provided, rather than patching.
