From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvtop: 3.3.2 -> 3.4.0, merge nvtopPackages into a single package
Date: Fri, 27 Nov 2026 18:16:16 +0000
Message-ID: <586196.rc4722560424@nixpkgs.nixlore.dev>
In-Reply-To: <586196.patch.5f83ee7aaf6b@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev> <586196.patch.5f83ee7aaf6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196#discussion_r4722560424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvtop/package.nix b/pkgs/by-name/nv/nvtop/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    (lib.cmakeBool "V3D_SUPPORT" v3d)
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ]
> +  ++ lib.optional nvidia autoAddDriverRunpath;

```suggestion
  ++ lib.optionals nvidia [
    autoAddDriverRunpath
  ];
```
Nit: avoid using `lib.optional`.
