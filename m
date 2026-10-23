From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 09:13:20 +0000
Message-ID: <576266.c6361551295@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6361551295
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm [@mserajnik](https://github.com/mserajnik)'s analysis. This override works for me on 7.3 (unstable `02c087f`, InfinityBook Pro Gen8; Fn keys and backlight OK):
> 
> nixpkgs.overlays = [
>   (final: prev: {
>     linuxPackages_latest = prev.linuxPackages_latest.extend (kfinal: kprev: {
>       tuxedo-drivers = kprev.tuxedo-drivers.overrideAttrs (old: {
>         version = "4.25.0";
>         src = final.fetchFromGitLab {
>           group = "tuxedocomputers";
>           owner = "development/packages";
>           repo = "tuxedo-drivers";
>           rev = "v4.25.0";
>           hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
>         };
>         postPatch = (old.postPatch or "") + ''
>           substituteInPlace Makefile \
>             --replace-fail 'make -C $(KDIR) M=$(PWD) $(MAKEFLAGS)' '$(MAKE) -C $(KDIR) M=$(PWD)'
>         '';
>         postInstall =
>           final.lib.replaceStrings [ "usr/lib/udev" ] [ "files/usr/lib/udev" ] old.postInstall
>           + ''
>             rm -f $out/lib/modules/*/modules.*
>           '';
>       });
>     });
>   })
> ];
> * `$(MAKE)` instead of `make … $(MAKEFLAGS)` fixes the `(` error from the kmodigest flags.
> * 4.25.0 is needed for 7.3 (`struct acpi_driver` changes).
> * Upstream moved `usr/` to `files/usr/` in 4.21.0. That's why r-ryantm has been failing since then ([logs](https://nixpkgs-update-logs.nixos.org/linuxPackages.tuxedo-drivers/)). It also picks the `_rc` tags.
> * The `rm` is for [linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback) #576406](https://github.com/NixOS/nixpkgs/issues/576406) (`DEPMOD=true` works too).

How should we continue from here? Do you @fxthiry think that this can be already placed a a package update merge-request, or should be something elsde discussed about the changed module loading here?
