From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmixware: fix build with GCC 15
Date: Fri, 02 Jan 2026 04:51:55 +0000
Message-ID: <476087.rc2656828392@nixpkgs.nixlore.dev>
In-Reply-To: <476087.patch.92306f13ebdd@nixpkgs.nixlore.dev>
References: <476087@nixpkgs.nixlore.dev> <476087.patch.92306f13ebdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476087#discussion_r2656828392
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
> @@ -23,9 +23,12 @@ stdenv.mkDerivation {
> [...]
> -  # Workaround build failure on -fno-common toolchains:
> -  #   ld: mmix-config.o:(.bss+0x600): multiple definition of `buffer'; /build/ccDuGrwH.o:(.bss+0x20): first defined here
> -  env.NIX_CFLAGS_COMPILE = "-fcommon";
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Workaround build failure on -fno-common toolchains:
> +    #   ld: mmix-config.o:(.bss+0x600): multiple definition of `buffer'; /build/ccDuGrwH.o:(.bss+0x20): first defined here
> +    "-fcommon"
> +    "-std=gnu17"

This one needs comment too
