From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.linuxPackages: fix kernel modules building by setting makeFlags
Date: Sun, 24 Aug 2025 13:36:20 +0000
Message-ID: <430035.rc2296664321@nixpkgs.nixlore.dev>
In-Reply-To: <430035.patch.eaa4b7b00e39@nixpkgs.nixlore.dev>
References: <430035@nixpkgs.nixlore.dev> <430035.patch.eaa4b7b00e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430035#discussion_r2296664321
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
>        KVERSION="${kernel.modDirVersion}"
>        KDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>        KCFLAGS="-DCONFIG_LOGIWHEELS_FF -DCONFIG_LEDS_CLASS"
> +      ${builtins.toString kernelModuleMakeFlags}

If this is a list, then I guess what you wanted was:
```suggestion
      ${builtins.concatStringsSep " " kernelModuleMakeFlags}
```
