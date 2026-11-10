From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: stop the kernel module from referencing kernel.dev
Date: Tue, 10 Nov 2026 10:46:30 +0000
Message-ID: <574375.rc4523929181@nixpkgs.nixlore.dev>
In-Reply-To: <574375.rc4523440081@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev> <574375.rc4523440081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375#discussion_r4523929181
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
> +          "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/=/kernel"

I mean does the trailing slash get added?
