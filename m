From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 21:49:07 +0000
Message-ID: <514876.rc3204892473@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3197361275@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3197361275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3204892473
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  preConfigure = "autoconf";
> +
> +  configureFlags = [
> +    "--program-prefix=${programPrefix}"
> +  ];
> +
> +  enableParallelBuilding = true;
> +

I think that `topcom-check` is compiled during `make check` and exists to make sure `libTOPCOM.a` and `libCHECKREG.a` were built properly.  It doesn't call any of the other executables.  In fact, [the Arch build](https://gitlab.archlinux.org/archlinux/packaging/packages/topcom/-/blob/main/PKGBUILD?ref_type=heads#L46) just removes it entirely.
