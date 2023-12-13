From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 13 Dec 2023 16:02:48 +0000
Message-ID: <254299.rc1425568537@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1322439229@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1322439229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1425568537
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -27,10 +28,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      }
> +    )
>      # fix compile error on aarch64-darwin
> -    ./fix-type-mismatch.patch
> +    (
> +      fetchpatch {
> +        name = "fix-aarch64-darwin-type-mismatch.patch";
> +        url = "https://patch-diff.githubusercontent.com/raw/Eisenwave/voxel-io/pull/4.diff";

Added that comment. The stability of commit diff URLs should still not be overestimated, I also saw them disappear in case of force-pushes sometimes.
