From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Fri, 07 Aug 2026 17:22:24 +0000
Message-ID: <550208.rc3737552727@nixpkgs.nixlore.dev>
In-Reply-To: <550208.patch.b644b7e50a50@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev> <550208.patch.b644b7e50a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#discussion_r3737552727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
> @@ -119,9 +119,11 @@
>          lib.licenses.nvidiaCuda.shortName
>        ]
>        ++ lib.map (license: license.shortName) (lib.attrValues _cuda.lib.licenses);
> +      flattenLicense =
> +        license: if license ? licenses then lib.concatMap flattenLicense license.licenses else [ license ];
>      in
>      package:
>      lib.all (license: license.free || lib.elem (license.shortName or null) cudaLicenseNames) (

```suggestion
    lib.all (license: license.free or false || lib.elem (license.shortName or null) cudaLicenseNames) (
```
