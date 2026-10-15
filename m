From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:17:04 +0000
Message-ID: <573885.rc4279712128@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279712128
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-core/default.nix b/pkgs/development/rocm-modules/rocm-core/default.nix
> @@ -15,81 +15,88 @@
> [...]
>  
> -  setupHook = writeText "setupHook.sh" ''
> -    export ROCM_VERSION="${finalAttrs.version}"
> -    export ROCM_LIBPATCH_VERSION="${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
> -    export ROCM_BUILD_ID="${finalAttrs.env.ROCM_BUILD_ID}"
> -  '';
> +    setupHook = writeText "setupHook.sh" ''
> +      export ROCM_VERSION="${finalAttrs.version}"

Unclear to me what's reading this in the setup. Validate whether this should be the the padded three part form or can be removed.
