From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Thu, 30 Oct 2025 12:34:26 +0000
Message-ID: <456839.rc2477931304@nixpkgs.nixlore.dev>
In-Reply-To: <456839.rc2477004925@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev> <456839.rc2477004925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#discussion_r2477931304
X-GitHub-Login: OPNA2608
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

So you also run into issues with OpenCL, alright. Then I guess cross would *eventually* be able to test this, but not right now.

Will adjust to check for availability of SPIRV-LLVM-Translator without making it an explicit option, and mark big-endian as a bad platform of SPIRV-LLVM-Translator.
