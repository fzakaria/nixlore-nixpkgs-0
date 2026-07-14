From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 14 Jul 2026 16:53:11 +0000
Message-ID: <498040.rc3580998518@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3580998518
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -400,50 +468,61 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> -    )
> -    ++ lib.optionals stdenv.cc.isClang [
> -      llvmPackages.openmp
> -    ];
> +  )
> +  ++ lib.optionals stdenv.cc.isClang [
> +    llvmPackages.openmp
> +  ];

Was this to tackle the issue with torch compile? If so, the dep has been patched in `torch`'s code directly.
https://github.com/NixOS/nixpkgs/pull/535046
