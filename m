From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Thu, 30 Oct 2025 11:57:11 +0000
Message-ID: <456839.rc2477833697@nixpkgs.nixlore.dev>
In-Reply-To: <456839.rc2477004925@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev> <456839.rc2477004925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#discussion_r2477833697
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

You mean cross? Iunno... I have a PR to enable automatic cross tests for ppc64 (#443234), but mesa is failing earlier there due to Rust + LLVM + target triplet reasons (have to find the spoons to look into that...)

@NyCodeGHG did you happen to get far enough in your 32-bit POWER cross compilations (#443235) to build `mesa`? I imagine it would run into the same issue.
