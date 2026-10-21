From: "fxthiry" <fxthiry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Wed, 21 Oct 2026 19:33:56 +0000
Message-ID: <576266.c6324780610@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6324780610
X-GitHub-Login: fxthiry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm @mserajnik's analysis. This override works for me on 7.3 (unstable `02c087f`, InfinityBook Pro Gen8; Fn keys and backlight OK):

```nix
nixpkgs.overlays = [
  (final: prev: {
    linuxPackages_latest = prev.linuxPackages_latest.extend (kfinal: kprev: {
      tuxedo-drivers = kprev.tuxedo-drivers.overrideAttrs (old: {
        version = "4.25.0";
        src = final.fetchFromGitLab {
          group = "tuxedocomputers";
          owner = "development/packages";
          repo = "tuxedo-drivers";
          rev = "v4.25.0";
          hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
        };
        postPatch = (old.postPatch or "") + ''
          substituteInPlace Makefile \
            --replace-fail 'make -C $(KDIR) M=$(PWD) $(MAKEFLAGS)' '$(MAKE) -C $(KDIR) M=$(PWD)'
        '';
        postInstall =
          final.lib.replaceStrings [ "usr/lib/udev" ] [ "files/usr/lib/udev" ] old.postInstall
          + ''
            rm -f $out/lib/modules/*/modules.*
          '';
      });
    });
  })
];
```

- `$(MAKE)` instead of `make … $(MAKEFLAGS)` fixes the `(` error from the kmodigest flags.
- 4.25.0 is needed for 7.3 (`struct acpi_driver` changes).
- Upstream moved `usr/` to `files/usr/` in 4.21.0. That's why r-ryantm has been failing since then ([logs](https://nixpkgs-update-logs.nixos.org/linuxPackages.tuxedo-drivers/)). It also picks the `_rc` tags.
- The `rm` is for #576406 (`DEPMOD=true` works too).
