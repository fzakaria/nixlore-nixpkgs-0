From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Sat, 27 Sep 2025 13:31:04 +0000
Message-ID: <443520.rc2384168557@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2362785963@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2362785963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2384168557
X-GitHub-Login: alyssais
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

Maintaining a custom Makefile sounds like a lot more work than just running make once for each driver.
