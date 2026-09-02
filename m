From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Wed, 02 Sep 2026 09:04:06 +0000
Message-ID: <553976.rc3912471620@nixpkgs.nixlore.dev>
In-Reply-To: <553976.rc3908524216@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.rc3908524216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3912471620
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -112,7 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      lib.optionals useSharedLibraries [
>        bzip2
> -      curlMinimal
> +      (curlMinimal.override {
> +        # TODO: remove this override on staging
> +        gssSupport = true;
> +        scpSupport = !stdenv.hostPlatform.isSunOS;
> +      })

I'm not sure, the "cost" of doing a follow-up PR against staging is low-enough, and targeting `master` makes it easier to run tests such as the `nbp` one you shared. That being said, I don't feel strongly, happy to go with whatever option is more likely to land
