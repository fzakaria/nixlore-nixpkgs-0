From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 19 Jan 2026 12:02:27 +0000
Message-ID: <479404.rc2704481706@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2704481706
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openarc";
> +  version = "1.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/flowerysong/OpenARC/releases/download/v${finalAttrs.version}/openarc-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-amjs9jNVBEOGSMk5MCltHC8Vqa2QmW0lgY50XI698rw=";
> +  };

Please replace `fetchurl` with [`fetchFromGitHub`](#fetchfromgithub), which has some GitHub-specific optimizations. Note that this will require changing the package parameters as well (i.e. dropping `fetchurl` and adding `fetchFromGitHub`)
