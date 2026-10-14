From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 06:58:17 +0000
Message-ID: <573917.rc4267700192@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267700192
X-GitHub-Login: ethancedwards8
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

should we add an escape hatch to specify a version for cases like this? unsure
