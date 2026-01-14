From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: fix GCC15 build
Date: Wed, 14 Jan 2026 00:00:14 +0000
Message-ID: <479756.rc2688493602@nixpkgs.nixlore.dev>
In-Reply-To: <479756.rc2688278150@nixpkgs.nixlore.dev>
References: <479756@nixpkgs.nixlore.dev> <479756.rc2688278150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479756#discussion_r2688493602
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
> @@ -46,6 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # to add the namespace identifiers everywhere a dependency is used.
>      ./0002-Unvendor-dependencies.patch
> +    # GCC15 build fixes
> +    # Taken from https://github.com/shaka-project/shaka-packager/pull/1506,
> +    # but excludes the changes to the shell script as we do not use it.
> +    (fetchpatch {
> +      name = "GCC15-cstdint-includes";
> +      url = "https://github.com/shaka-project/shaka-packager/commit/50bf2264db47747be8999dfb35de571cd96f4d35.patch";

hash didnt change after changing the commit, i assume because the content is the same :)
