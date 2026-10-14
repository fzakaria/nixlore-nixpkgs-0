From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 07:23:40 +0000
Message-ID: <573917.rc4267892873@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4267700192@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4267700192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267892873
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
> @@ -92,6 +93,14 @@ buildRedist (finalAttrs: {
>      popd >/dev/null
>    '';
>  
> +  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
> +  dontPkgConfigCheckVersion = true; # 13.4 vs 13.4.92

Why not, but we could always do that later if we find actual examples that would need it.
I would not add it in the first version.
