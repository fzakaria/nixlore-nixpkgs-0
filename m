From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 5.0.1 -> 5.1.0
Date: Wed, 25 Mar 2026 06:58:37 +0000
Message-ID: <502842.rc2986201476@nixpkgs.nixlore.dev>
In-Reply-To: <502842.patch.87bc1235066a@nixpkgs.nixlore.dev>
References: <502842@nixpkgs.nixlore.dev> <502842.patch.87bc1235066a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502842#discussion_r2986201476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -117,16 +118,22 @@ in
> [...]
> +    # Blender actually wants a more recent version of eigen. However, the
> +    # ceres-solver dependency propagates eigen 3 and appears to be incompatible
> +    # with more recent versions.
> +    ./eigen-3-compat.patch
> +  ]
>    # Minimal backport of hiprt 3.x support from https://projects.blender.org/blender/blender/pulls/144889
> -  patches = lib.optional rocmSupport ./hiprt-3-compat.patch;
> +  ++ lib.optional rocmSupport ./hiprt-3-compat.patch;

```suggestion
  ++ lib.optionals rocmSupport [
     ./hiprt-3-compat.patch;
  ]
```

Being explicit is a good idea and less prone to syntax errors.
