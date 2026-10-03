From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comfyui: compose python packageOverrides with the caller's
Date: Sat, 03 Oct 2026 21:09:58 +0000
Message-ID: <564687.rc4174870178@nixpkgs.nixlore.dev>
In-Reply-To: <564687.patch.d94ac82717d1@nixpkgs.nixlore.dev>
References: <564687@nixpkgs.nixlore.dev> <564687.patch.d94ac82717d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564687#discussion_r4174870178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -6,25 +6,37 @@
>    makeBinaryWrapper,
>    python3,
>    stdenvNoCC,
> +  # Deliberately not named `cudaPackages`: callPackage supplies any argument
> +  # whose name is a top-level attribute, so that spelling would silently
> +  # resolve to the default cudaPackages (12.9) and this default would never
> +  # apply.
> +  torchCudaPackages ? cudaPackages_13,

This can be done by just overwriting cudaPackages_13, despite being a bit dirty.
