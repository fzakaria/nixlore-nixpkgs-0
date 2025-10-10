From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.13.1 -> 0.14.0
Date: Fri, 10 Oct 2025 16:43:46 +0000
Message-ID: <450677.rc2421198500@nixpkgs.nixlore.dev>
In-Reply-To: <450677.rc2421182630@nixpkgs.nixlore.dev>
References: <450677@nixpkgs.nixlore.dev> <450677.rc2421182630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450677#discussion_r2421198500
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -35,14 +41,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    };
>  
>    # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
>    postPatch = ''
>      substituteInPlace tests/src/tests.rs --replace-fail 'ARGS.num_threads' 'ARGS.test_threads'
>      substituteInPlace tests/src/args.rs --replace-fail 'num_threads' 'test_threads'
> +    substituteInPlace crates/typst-cli/build.rs \
> +      --replace-fail '"cargo:rustc-env=TYPST_COMMIT_SHA={}", typst_commit_sha()' "\"cargo:rustc-env=TYPST_COMMIT_SHA={}\", \"$(cat COMMIT | cut -c1-8)\""

Because this is not reproducible.
