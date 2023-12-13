From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 13 Dec 2023 14:25:20 +0000
Message-ID: <254299.rc1425431791@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1322439229@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1322439229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1425431791
X-GitHub-Login: mweinelt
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

You can and should always reference the relevant PR and describe what it does in a comment right next to the patch URL, again best of both worlds.
