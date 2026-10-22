From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kvmfr: install modules through modules_install
Date: Thu, 22 Oct 2026 08:01:59 +0000
Message-ID: <576593.rc4345900138@nixpkgs.nixlore.dev>
In-Reply-To: <576593.patch.242911b5af46@nixpkgs.nixlore.dev>
References: <576593@nixpkgs.nixlore.dev> <576593.patch.242911b5af46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576593#discussion_r4345900138
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -21,11 +21,18 @@ stdenv.mkDerivation {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "KVER=${kernel.modDirVersion}"
>      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=${placeholder "out"}"
> +    "INSTALL_MOD_DIR=kernel/drivers/misc"
> +    "DEPMOD=true"

This line can be removed now that it's set in the common kernel make flags.
