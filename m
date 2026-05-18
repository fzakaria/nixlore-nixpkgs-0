From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlottie: fix build on darwin
Date: Mon, 18 May 2026 06:38:35 +0000
Message-ID: <520951.rc3256821135@nixpkgs.nixlore.dev>
In-Reply-To: <520951.patch.890d046e97c6@nixpkgs.nixlore.dev>
References: <520951@nixpkgs.nixlore.dev> <520951.patch.890d046e97c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520951#discussion_r3256821135
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      # rename format to run-clang-format to avoid conflict
> +      url = "https://github.com/Samsung/rlottie/pull/590.patch";
> +      hash = "sha256-IZNW0ehQujvGi17XjnmCY2iRcS5iENpCXGEqg+T7nvQ=";
> +    })
> +  ];
> +

these should be vendored into nixpkgs due to these urls being unstable and can change (invalidating the hash, then breaking the build)
