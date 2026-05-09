From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 04:50:35 +0000
Message-ID: <514876.rc3212478372@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3210967808@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3210967808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212478372
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    onetbb
> +    python3
> +    readline
> +    singular
> +    texinfo
> +    time
> +    topcom
> +    xz

I didn't know that the `makeWrapper` executables didn't have to be in `buildInputs`, thanks for the heads-up.

Regarding the extraneous packages: 
- `coinmp` and `coin-utils` shouldn't be there (`csdp` is a part of the same `COIN-OR` project, but it's obviously packaged separately, and I think ther others aren't used)
- `jansson` isn't used anywhere that I can find either
- I don't know what the deal is with `ncurses`.  On the installation Wiki page, they recommend it for [some distros](https://github.com/Macaulay2/M2/wiki/Building-M2-from-source-using-Autotools#fedora) but not for [others](https://github.com/Macaulay2/M2/wiki/Building-M2-from-source-using-Autotools#arch-linux).  Without it, the configure script (seems like it) finds `libtinfo` on its own, and that's what it's really after.
- `openssl` is used by the [`m2/http.m2`](https://github.com/Macaulay2/M2/blob/661767fb25505390010482cb453d5d140804acdf/M2/Macaulay2/m2/http.m2#L47) core package.
- `time` is another one that they say should be installed, but you're right that removing it doesn't seem to affect anything

Did you run all of the package tests (`M2 --check 3`)?  I remember that's how I found the `openssl` thing (it's only mentioned as a dependency one time and it's in the documentation for a random function).  I think this is a good final list, but I'm going to check to make sure (this will take a while).
