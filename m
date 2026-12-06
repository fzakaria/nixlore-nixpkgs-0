From: "awlancs" <awlancs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/decklink: fails to build with missing .cer files
Date: Sun, 06 Dec 2026 13:01:36 +0000
Message-ID: <597694.c7457825906@nixpkgs.nixlore.dev>
In-Reply-To: <597694@nixpkgs.nixlore.dev>
References: <597694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597694#issuecomment-7457825906
X-GitHub-Login: awlancs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some vibecoding to try and find the issue (sorry).

Likely related to https://github.com/NixOS/nixpkgs/issues/575192, with a potential fix in https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6235759112

Slopped-up work-around for the time being:
For a different kernel version change `linuxPackages_latest` to whatever you use.
```nix
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (final: prev: {
    decklink = prev.decklink.overrideAttrs (old: {
      installPhase = ''
        runHook preInstall
        make -C $KERNELDIR M=$moduleRoot/blackmagic-$bmVersion modules_install ${lib.escapeShellArgs final.kernelModuleMakeFlags}
        make -C $KERNELDIR M=$moduleRoot/blackmagic-io-$bmVersion modules_install ${lib.escapeShellArgs final.kernelModuleMakeFlags}
        runHook postInstall
      '';
    });
  });
```
