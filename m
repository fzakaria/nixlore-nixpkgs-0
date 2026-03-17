From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: fix big-endian upb decoding issues
Date: Tue, 17 Mar 2026 07:11:46 +0000
Message-ID: <499461.rc2944819817@nixpkgs.nixlore.dev>
In-Reply-To: <499461.patch.bb4c90781001@nixpkgs.nixlore.dev>
References: <499461@nixpkgs.nixlore.dev> <499461.patch.bb4c90781001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499461#discussion_r2944819817
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -65,6 +65,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # https://github.com/protocolbuffers/protobuf/pull/25363
> +      (fetchpatch {
> +        url = "https://github.com/protocolbuffers/protobuf/commit/8282f0f8ecf8b847e5964a308e041ba3b049811c.patch";
> +        hash = "sha256-4c/yLuAd29Cxrz6I9F2Lj02lW2bazIcGb+86uxZY7qA=";
> +      })
> +      # Fix packed enum decoding on big-endian platforms
> +      # https://github.com/protocolbuffers/protobuf/pull/25683
> +      ./patches/fix-upb-packed-enum-be.patch

There's already a `.patch` file next to all the Nix files.

https://github.com/NixOS/nixpkgs/blob/fc1fed271b9c9808a520502058aea76b00fc5f35/pkgs/development/libraries/protobuf/fix-upb-linkarr-sentinel-init.patch

Prolly fine to just throw this in there as well, instead of making a new subdir (unless the package maintainers think otherwise).


```suggestion
      ./fix-upb-packed-enum-be.patch
```

(and move the file accordingly ofc)
