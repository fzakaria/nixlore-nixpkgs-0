From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: maximise mmap ASLR entropy
Date: Sat, 25 Apr 2026 11:30:59 +0000
Message-ID: <510943.rc3141878268@nixpkgs.nixlore.dev>
In-Reply-To: <510943.rc3139129511@nixpkgs.nixlore.dev>
References: <510943@nixpkgs.nixlore.dev> <510943.rc3139129511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510943#discussion_r3141878268
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -87,6 +92,28 @@ in
> [...]
> +          let
> +            kernel = config.boot.kernelPackages.kernel;
> +            isYes = kernel.config.isYes or (_: false);
> +          in
> +          lib.mkDefault (
> +            if isYes "ARM64_64K_PAGES" then
> +              29
> +            else if isYes "ARM64_16K_PAGES" then

I doubt we plan to drop support for the RPi kernels before the branchoff, so this should probably be set to 24, not more.
