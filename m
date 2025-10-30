From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 19:55:13 +0000
Message-ID: <455775.rc2479341975@nixpkgs.nixlore.dev>
In-Reply-To: <455775.patch.94ed560a9511@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.patch.94ed560a9511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2479341975
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -19,9 +16,20 @@
>  # - Update packageAliases.linux_latest to the latest version
>  # - Update linux_latest_hardened when the patches become available
>  
> -with linuxKernel;
> -
>  let
> +  inherit (lib) recurseIntoAttrs;

Why pull in `recurseIntoAttrs` and not `dontRecurseIntoAttrs` (changed below)?
