From: "jkotran" <jkotran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Sat, 17 Jan 2026 18:40:09 +0000
Message-ID: <471331.c3764196830@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3764196830
X-GitHub-Login: jkotran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot figure out how to create an overlay that forces my local (latest unstable 26.05) to work with the various fixes here and in the PR. I keep getting the following errors when applying them. It would be helpful if there could be a snippet or patch note in the PR that helps apply an overlay (or even outright replace the package).
> 

You might be able to disregard this bug report. It's been marked as Closed.

If you use classic channels, be sure to `nixos-rebuild switch --upgrade` to freshen everything on your computer.

Otherwise, this worked for me 100% in my configuration.nix:

```
  #
  # Nixpkgs
  #
  # BUG: https://github.com/nixos/nixpkgs/issues/471331
  nixpkgs.overlays = [
    (final: prev: {
      xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (old: {
        installPhase = ''
          # Create the firmware directory
          mkdir -p $out/lib/firmware

          # Install the standard bin file (just in case)
          install -Dm644 xow_dongle.bin $out/lib/firmware/xow_dongle.bin

          ln -s $out/lib/firmware/xow_dongle.bin $out/lib/firmware/xone_dongle_02fe.bin

          # Handle the other model mentioned in the bug report (optional, but safe to keep)
          if [ -f xow_dongle_045e_02e6.bin ]; then
            install -Dm644 xow_dongle_045e_02e6.bin $out/lib/firmware/xone_dongle_02e6.bin
          fi
        '';
      });
    })
  ];
```


```
