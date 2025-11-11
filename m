From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wml: 2.0.11 -> 2.32.0, adopt
Date: Tue, 11 Nov 2025 14:32:21 +0000
Message-ID: <460274.rc2514463690@nixpkgs.nixlore.dev>
In-Reply-To: <460274.patch.611c679d7d33@nixpkgs.nixlore.dev>
References: <460274@nixpkgs.nixlore.dev> <460274.patch.611c679d7d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460274#discussion_r2514463690
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wml/package.nix b/pkgs/by-name/wm/wml/package.nix
> @@ -1,92 +1,81 @@
> [...]
> -  #   ld: iselect_browse.o:(.bss+0x2020): multiple definition of `Line'; iselect_main.o:(.bss+0x100000): first defined here
> -  env.NIX_CFLAGS_COMPILE = "-fcommon";
> +  preConfigure = ''
> +    ln -s ${shlomif-cmake-modules}/shlomif-cmake-modules/Shlomif_Common.cmake cmake/
> +  '';
>  
> -  hardeningDisable = [ "format" ];
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

please prefer a patch, or at least `substituteInPlace --replace-fail`. `CMAKE_POLICY_VERSION_MINIMUM` as a flag runs the risk of later *downgrading* cmake: Upstream might upgrade their cmake version requirements, but the flag will override that back down to 3.5. A patch or substitute will instead loudly complain once the substitution fails, leading to actual useful build-time errors during the update and less pain of forgotten code.

Also prefer bumping straight to 3.10, as 3.5 is already deprecated by cmake upstream.
