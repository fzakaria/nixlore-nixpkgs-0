From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: fix build failures with cuda and darwin
Date: Fri, 07 Aug 2026 04:28:58 +0000
Message-ID: <549747.rc3733431506@nixpkgs.nixlore.dev>
In-Reply-To: <549747.rc3732088133@nixpkgs.nixlore.dev>
References: <549747@nixpkgs.nixlore.dev> <549747.rc3732088133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549747#discussion_r3733431506
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
> @@ -29,15 +29,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cudaPackages.cuda_nvcc
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "WITHOUT_GAVL" (!stdenv.hostPlatform.isLinux))
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    (lib.cmakeFeature "CUDAToolkit_ROOT" "${lib.getBin cudaPackages.cuda_nvcc}")

From searching around the repo it seems there is some history on this hook not being consistent(including in the PR you linked). I don't think it is hurting anything being there, and it tests good with it so I mean if someone is 100% sure it works I would be okay with it.
