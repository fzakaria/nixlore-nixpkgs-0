From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: rocm support
Date: Wed, 05 Aug 2026 12:26:29 +0000
Message-ID: <549361.rc3720523572@nixpkgs.nixlore.dev>
In-Reply-To: <549361.patch.593308817efb@nixpkgs.nixlore.dev>
References: <549361@nixpkgs.nixlore.dev> <549361.patch.593308817efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549361#discussion_r3720523572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
> @@ -74,6 +101,14 @@ stdenv'.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "WITH_OPENBLAS" withOpenblas)
>      (lib.cmakeBool "WITH_RUY" withRuy)
>      (lib.cmakeBool "WITH_MKL" withMkl)
> +    (lib.cmakeBool "WITH_HIP" rocmSupport)
> +  ]
> +  ++ lib.optionals rocmSupport [
> +    "-DCMAKE_SKIP_RPATH=ON"

```suggestion
    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
```
