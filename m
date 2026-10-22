From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-fanatecff: install module via modules_install
Date: Thu, 22 Oct 2026 15:08:42 +0000
Message-ID: <576845.rc4350026198@nixpkgs.nixlore.dev>
In-Reply-To: <576845.patch.29ba1bffb607@nixpkgs.nixlore.dev>
References: <576845@nixpkgs.nixlore.dev> <576845.patch.29ba1bffb607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576845#discussion_r4350026198
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -40,9 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "DEPMOD=true"
>    ];
>  
> +  installTargets = [ "modules_install" ];
> +
> +  installFlags = [
> +    "-C"
> +    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"

The kernel build path `${kernel.dev}/lib/modules/${kernel.modDirVersion}/build` appears twice now. Maybe we could define it in the let as `kernelBuildDir` to remove the duplication?
