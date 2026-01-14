From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Wed, 14 Jan 2026 01:26:34 +0000
Message-ID: <461756.rc2688625938@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2686301981@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2686301981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2688625938
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -16,6 +14,15 @@ let
> [...]
>      enableParallelBuilding = true;
>      doCheck = true;
> +
> +    nativeBuildInputs = [
> +      nim
> +    ];
> +
> +    buildInputs = [

It does _not_ work with `buildInputs`, see CI errors.

The current code uses `depsBuildBuild`, which is correct, because it's used during build to generate code for the build platform. See my essay on deps here: https://discourse.nixos.org/t/frustrations-about-splicing/49607/21?u=waffle8946

I truly don't understand why you changed it to anything else?
