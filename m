From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Fri, 03 Oct 2025 09:14:30 +0000
Message-ID: <448069.rc2401320227@nixpkgs.nixlore.dev>
In-Reply-To: <448069.rc2400008570@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.rc2400008570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2401320227
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
> @@ -7,6 +7,89 @@
> [...]
> +                  # Variable of the Linux src tree's main Makefile.
> +                  "INSTALL_MOD_PATH=$(out)"
> +                ];
> +
> +                buildFlags = [ "modules" ];
> +                installTargets = [ "modules_install" ];
> +
> +                src = final.linkFarm "hello-module-src" [

You could do "nixos/tests/kernel-generic.nix" → "nixos/tests/kernel-generic/default.nix" and then put them alongside.
