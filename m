From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 10:42:41 +0000
Message-ID: <576266.c6363071889@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6363071889
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cguentherTUChemnitz 

Thanks for this, as it turns out not off-topic at all:

This shows that the fan table revert I mentioned in my comment above is not the right fix. The throttling only happens because tailord 0.3.1, which nixpkgs packages as `tuxedo-rs`, controls only one of the two fans on the InfinityBook Pro AMD Gen9 and Gen10. tuxedo-rs main fixes that (https://github.com/AaronErhardt/tuxedo-rs/pull/185), and with it the unmodified 4.25.0 runs without throttling for me, with both fans running (I somehow never noticed that only one was running under load with 0.3.1, but I was able to confirm this too). I added that info to the upstream issue and closed it accordingly, since it is not a tuxedo-drivers bug.

So I dropped the second `substituteInPlace` from my override and use a newer tuxedo-rs. This is my full overlay now:

```nix
nixpkgs.overlays = [
  (final: prev: {
    linuxPackages_latest = prev.linuxPackages_latest.extend (
      kfinal: kprev: {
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
            substituteInPlace Makefile --replace-fail ' $(MAKEFLAGS)' ""
          '';
          makeFlags = old.makeFlags ++ [ "DEPMOD=true" ];
          postInstall = builtins.replaceStrings [ "usr/lib/udev" ] [ "files/usr/lib/udev" ] old.postInstall;
        });
        yt6801 = kprev.yt6801.overrideAttrs (old: {
          makeFlags = kfinal.kernelModuleMakeFlags ++ old.makeFlags ++ [ "DEPMOD=true" ];
        });
      }
    );
    tuxedo-rs = prev.tuxedo-rs.overrideAttrs (
      finalAttrs: _: {
        version = "0.3.1-unstable-2026-07-24";
        src = final.fetchFromGitHub {
          owner = "AaronErhardt";
          repo = "tuxedo-rs";
          rev = "74bbabeedfa2e53c80600623940fef87741b61d7";
          hash = "sha256-TPhfLXvesz0YYK/OVlcG7w4wr4dEcehx7OqMkqHjkzU=";
        };
        cargoDeps = final.rustPlatform.fetchCargoVendor {
          inherit (finalAttrs) src;
          hash = "sha256-c3D2/Dzop5FfRaAQ4eQGOlirrc4CvOQ/WanyL89FcNM=";
        };
        # main still reports 0.3.1.
        doInstallCheck = false;
      }
    );
  })
];
```
