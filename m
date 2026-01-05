From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch-free: fix with gcc15
Date: Mon, 05 Jan 2026 15:28:55 +0000
Message-ID: <477178.rc2661892131@nixpkgs.nixlore.dev>
In-Reply-To: <477178.rc2661799349@nixpkgs.nixlore.dev>
References: <477178@nixpkgs.nixlore.dev> <477178.rc2661799349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477178#discussion_r2661892131
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
> @@ -37,10 +29,16 @@ mkLibretroCore {
>      "HAVE_PARALLEL_RSP=1"
>      "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
>    ];
> -  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
> -    sed -i -e '1 i\CPUFLAGS += -DARM_FIX -DNO_ASM -DARM_ASM -DDONT_WANT_ARM_OPTIMIZATIONS -DARM64' Makefile \
> -    && sed -i -e 's,CPUFLAGS  :=,,g' Makefile
> -  '';
> +  postPatch =

I guess that is what I get for basing it on nixos-unstable :) Will rebase, thanks!
