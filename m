From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0-rc.3 -> 1.0.0-rc.5
Date: Mon, 07 Sep 2026 16:19:55 +0000
Message-ID: <558418.rc3951363727@nixpkgs.nixlore.dev>
In-Reply-To: <558418.patch.3075fb5bdf96@nixpkgs.nixlore.dev>
References: <558418@nixpkgs.nixlore.dev> <558418.patch.3075fb5bdf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558418#discussion_r3951363727
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -88,11 +90,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  # tests share global state and fail depending on execution order,
> -  # upstream uses nexttest to run tests in separate processes
>    useNextest = true;
> +  cargoTestFlags = [
> +    "--package"
> +    "rustfs"
> +    "--no-fail-fast"

I left this in here on purpose. If the tests fail I think it's worth having all the failed tests listed up front.
