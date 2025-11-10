From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-{single,multi}-disk-zfs-image: fix references to kernel modules
Date: Mon, 10 Nov 2025 14:31:26 +0000
Message-ID: <460070.rc2510795036@nixpkgs.nixlore.dev>
In-Reply-To: <460070.patch.20501b5a2764@nixpkgs.nixlore.dev>
References: <460070@nixpkgs.nixlore.dev> <460070.patch.20501b5a2764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460070#discussion_r2510795036
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
> @@ -126,6 +126,7 @@ let
>      with config.boot;
>      [
>        kernelPackages.kernel
> +      (lib.getOutput "modules" kernelPackages.kernel)
>        kernelPackages.${pkgs.zfs.kernelModuleAttribute}

Do we actually need `kernelPackages.kernel` still? Does it have any modules that are relevant to this?

Also, do we now need to fetch the modules output of `kernelPackages.${pkgs.zfs.kernelModuleAttribute}` as well?
