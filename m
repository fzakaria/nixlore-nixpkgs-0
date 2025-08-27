From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:08:29 +0000
Message-ID: <437452.rc2303347019@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303347019
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  hardeningDisable = [ "pic" ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +    make -C ${KDIR} -j$NIX_BUILD_CORES M=$(pwd -P) ARCH=${stdenv.hostPlatform.linuxArch} CROSS_COMPILE=${CROSS_COMPILE} modules
> +  '';

Please do not override entire phases whenever possible. See the Nixpkgs manual for instructions on how to set up flags and custom build targets.
