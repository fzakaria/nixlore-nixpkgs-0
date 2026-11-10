From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: stop the kernel module from referencing kernel.dev
Date: Tue, 10 Nov 2026 09:45:05 +0000
Message-ID: <574375.rc4523344992@nixpkgs.nixlore.dev>
In-Reply-To: <574375.patch.dcd9251e3076@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev> <574375.patch.dcd9251e3076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375#discussion_r4523344992
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -240,6 +240,8 @@ in
>            "KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>            "DEPMOD=true"
>            "INSTALL_MOD_STRIP=1"
> +          # Remove kernel.dev references added by rustc from out-of-tree modules
> +          "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/=${kernel}/"

I meant the literal string `kernel`, referencing the kernel outpath doesn't really make sense here because none of the files have ever been there anyway.
