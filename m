From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Thu, 02 Oct 2025 20:39:05 +0000
Message-ID: <448069.rc2400008570@nixpkgs.nixlore.dev>
In-Reply-To: <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2400008570
X-GitHub-Login: elliotberman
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

I'm happy to split this out into real files, I wasn't sure the best place to put them.
