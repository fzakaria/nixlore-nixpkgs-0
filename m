From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: maximise mmap ASLR entropy
Date: Fri, 24 Apr 2026 16:47:48 +0000
Message-ID: <510943.rc3139129511@nixpkgs.nixlore.dev>
In-Reply-To: <510943.patch.4971c9331a72@nixpkgs.nixlore.dev>
References: <510943@nixpkgs.nixlore.dev> <510943.patch.4971c9331a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510943#discussion_r3139129511
X-GitHub-Login: yuyuyureka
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

This check does not work on any nixpkgs-packaged kernel, as the individual kernel config values are not exposed to the evaluation by default (this would require enabling the IFD-based parsing of the configfile).

As a result, the systemd-sysctl service started failing on my Apple Silicon machine attempting to set the vm.mmap_rnd_bits to 31.

Either this would have to be decided at build- or runtime, or we could use 29 as the default on aarch64.
