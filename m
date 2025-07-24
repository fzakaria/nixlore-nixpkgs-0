From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Thu, 24 Jul 2025 19:19:35 +0000
Message-ID: <426285.rc2229375032@nixpkgs.nixlore.dev>
In-Reply-To: <426285.patch.50fbd3334953@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev> <426285.patch.50fbd3334953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#discussion_r2229375032
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -170,9 +172,15 @@ jdk.overrideAttrs (oldAttrs: rec {
> [...]
>      unzip
>      rsync
> +    shaderc # glslc
>    ]
>    ++ oldAttrs.nativeBuildInputs;
>  
> +  buildInputs = [
> +    vulkan-headers

Are `shaderc` and  `vulkan-headers` required for new release build?  Not a blocker but if this is not necessary we may remove them.
