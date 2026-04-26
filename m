From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: maximise mmap ASLR entropy
Date: Sun, 26 Apr 2026 23:49:45 +0000
Message-ID: <510943.rc3144370965@nixpkgs.nixlore.dev>
In-Reply-To: <510943.rc3139129511@nixpkgs.nixlore.dev>
References: <510943@nixpkgs.nixlore.dev> <510943.rc3139129511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510943#discussion_r3144370965
X-GitHub-Login: brendon-boldt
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

I ran into this very issue a couple days ago (https://github.com/NixOS/nixpkgs/issues/513512).  If nixpkgs isn't going to be handling RPi-specific stuff, where should the RPi-specific logic go and how would that be set in a config?
