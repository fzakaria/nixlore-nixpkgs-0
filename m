From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.broadcom_sta: install module through modules_install
Date: Fri, 23 Oct 2026 09:18:19 +0000
Message-ID: <576651.rc4358000748@nixpkgs.nixlore.dev>
In-Reply-To: <576651.patch.6f5f4edd2eb1@nixpkgs.nixlore.dev>
References: <576651@nixpkgs.nixlore.dev> <576651.patch.6f5f4edd2eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576651#discussion_r4358000748
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -85,7 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = map (patch: "${rpmFusionPatches}/${patch}") patchset;
>  
> -  makeFlags = [ "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}" ];
> +  makeFlags = kernelModuleMakeFlags ++ [
> +    "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}"

Do you not need `INSTALL_MOD_PATH`/`INSTALL_MOD_DIR`/`DEPMOD`?
