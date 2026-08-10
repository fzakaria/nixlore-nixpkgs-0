From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Mon, 10 Aug 2026 22:13:34 +0000
Message-ID: <542085.rc3753800641@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.5834faad7a54@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.5834faad7a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3753800641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ipu7-drivers/default.nix b/pkgs/os-specific/linux/ipu7-drivers/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "KERNELRELEASE=${kernel.modDirVersion}"
> +    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  preInstall = ''
> +    sed -i -e "s,INSTALL_MOD_DIR=,INSTALL_MOD_PATH=$out INSTALL_MOD_DIR=," Makefile

Please use substituteInPlace
