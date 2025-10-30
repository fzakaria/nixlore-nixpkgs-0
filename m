From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Thu, 30 Oct 2025 09:55:35 +0000
Message-ID: <456839.rc2477220902@nixpkgs.nixlore.dev>
In-Reply-To: <456839.rc2477004925@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev> <456839.rc2477004925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#discussion_r2477220902
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -68,20 +69,27 @@
>      "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
>      "virgl" # QEMU virtualized GPU (aka VirGL)
>      "zink" # generic OpenGL over Vulkan, experimental
> +  ]
> +  ++ lib.optionals withOpenCL [
> +    "asahi" # Apple AGX

Disabling `withOpenCL` should not disable drivers that depend on this. I'd rather have a separate `platformHasCLC` flag or something.
