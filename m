From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:55:18 +0000
Message-ID: <440963.rc2332008653@nixpkgs.nixlore.dev>
In-Reply-To: <440963.rc2331988414@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.rc2331988414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2332008653
X-GitHub-Login: savyajha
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

I think we cannot _not_ have a build time dependency on jemalloc if enabled because the tests need to pass on it.
