From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kvmfr: install modules through modules_install
Date: Thu, 22 Oct 2026 16:57:23 +0000
Message-ID: <576593.rc4351139280@nixpkgs.nixlore.dev>
In-Reply-To: <576593.rc4345900138@nixpkgs.nixlore.dev>
References: <576593@nixpkgs.nixlore.dev> <576593.rc4345900138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576593#discussion_r4351139280
X-GitHub-Login: makuru-org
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

I mean, as there a lot of of people failing to update.
