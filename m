From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 07 Aug 2026 09:30:58 +0000
Message-ID: <539937.rc3734807795@nixpkgs.nixlore.dev>
In-Reply-To: <539937.patch.91ea81b5436c@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.patch.91ea81b5436c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3734807795
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -79,13 +82,61 @@ stdenv.mkDerivation {
> [...]
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    ./bootstrap.sh \
> -      --with-xmlada=${xmlada.src} \
> -      --with-kb=${gprConfigKbSrc} \
> -      --prefix=$out

I _think_ the point of the changes in this file are that `bootstrap.sh` effectively performs both build and install, and you're splitting those parts out into separate build and install phases.

Personally, I'd prefer to use the upstream scripts for building and packaging rather than duplicating them here, since that means upstream packaging changes (e.g. adding a new executable in `bin/`) won't require someone spotting them and making manual changes in our packaging code.  That means the packaging may not have the neat build/install split that other packages have, but that's a sensible tradeoff IMVHO.

If we are going to reimplement the upstream package's `bootstrap.sh` script in the packaging code, we at the very least need to include comments explaining that that's what we're doing and why.

It's also very possible I've misunderstood what's going on here, but I think that indicates another need for more comments!
