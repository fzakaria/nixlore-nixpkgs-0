From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Mon, 22 Sep 2025 02:30:34 +0000
Message-ID: <443520.rc2366578103@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2362785963@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2362785963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2366578103
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    dpkg-source --before-build .
> +    cp -fv ${./Makefile} ./Makefile

But that's just the PCIe variant of the driver. There are several other variants scattered in different folders, so a custom Makefile to tie them up should be fine.
