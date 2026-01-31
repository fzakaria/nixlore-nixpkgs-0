From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Sat, 31 Jan 2026 10:37:44 +0000
Message-ID: <456839.rc2749372395@nixpkgs.nixlore.dev>
In-Reply-To: <456839.patch.535716a66bde@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev> <456839.patch.535716a66bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#discussion_r2749372395
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -77,20 +74,29 @@
>      "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
>      "virgl" # QEMU virtualized GPU (aka VirGL)
>      "zink" # generic OpenGL over Vulkan, experimental
> +  ]
> +  # See platformOpenCLWorks
> +  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform spirv-llvm-translator) [

Wonder if there's a way to DRY this condition. Maybe making it a function argument with a default isn't that bad after all...
