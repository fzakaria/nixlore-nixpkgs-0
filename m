From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: stop the kernel module from referencing kernel.dev
Date: Thu, 15 Oct 2026 10:41:31 +0000
Message-ID: <574375.rc4281969295@nixpkgs.nixlore.dev>
In-Reply-To: <574375.patch.dcd9251e3076@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev> <574375.patch.dcd9251e3076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375#discussion_r4281969295
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
> @@ -29,8 +29,16 @@ stdenv.mkDerivation {
>      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>      "INSTALL_MOD_PATH=${placeholder "out"}"
>      "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
> +    # remove references to kernel.dev, which was added by rustc
> +    "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/="

Maybe this should go into common module build flags? CC @NixOS/linux-kernel
