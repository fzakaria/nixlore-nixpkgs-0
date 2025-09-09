From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:38:19 +0000
Message-ID: <440963.rc2331988414@nixpkgs.nixlore.dev>
In-Reply-To: <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2331988414
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -84,6 +147,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  preCheck = lib.optionalString enableJemalloc ''
> +    export LD_PRELOAD="${jemalloc}/lib/libjemalloc.so.2"
> +  '';
> +
> +  postInstall = lib.optionalString enableJemalloc ''
> +    wrapProgram $out/bin/conduwuit \
> +      --set LD_PRELOAD "${jemalloc}/lib/libjemalloc.so.2"
> +  '';

this causes a rebuild of the whole continuwuity when `enableJemalloc` is changed, even though, if we eliminate the other ways of including jemalloc besides the preload one (which should be the only effective one here anyway), toggling jemalloc on/off will amount to just swapping out the shell script, which could be done by using a "wrapper" derivation without rebuilding the Rust code

upd: although, `preCheck` also relying on `enableJemalloc` could be an issue..
