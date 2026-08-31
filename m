From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Mon, 31 Aug 2026 11:20:50 +0000
Message-ID: <557495.rc3893958941@nixpkgs.nixlore.dev>
In-Reply-To: <557495.rc3886112698@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev> <557495.rc3886112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#discussion_r3893958941
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_11;
>      fetcherVersion = 4;
> -    hash = "sha256-MTB3PWV0PP0yJ9tJFgtV1TBm1E06Sa/ZfsCSQHCHSss=";
> +    hash = "sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=";

I think this happened to me before with readest, but I'm not sure why. I still get a conflict, this time with a different hash:

```shellSession
error: hash mismatch in fixed-output derivation '/nix/store/dg6ncjy0g92yqqbqxxs7w64yjsyr28nb-readest-pnpm-deps.drv':
         specified: sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=
            got:    sha256-veOX2dxVn4pDdjt7Vk01MdqYAk2CUIYzzvJIbG8oTJc=
```

I figured this may be an issue of reproducibility, so I tried building with flakes, but it hasn't solved it:

```shellSession
error: hash mismatch in fixed-output derivation '/nix/store/dg6ncjy0g92yqqbqxxs7w64yjsyr28nb-readest-pnpm-deps.drv':
         specified: sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=
            got:    sha256-Dnz9jOTh+xxV4fhqbQYUwBQDb/lDGUuy04YzsC0nWA0=
```
