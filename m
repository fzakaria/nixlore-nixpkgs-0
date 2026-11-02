From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Mon, 02 Nov 2026 10:48:56 +0000
Message-ID: <576266.c6575253080@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6575253080
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BerriJ

I am currently using this config for TUXEDO InfinityBook Pro 14 - Gen10 - AMD, until we get the merges through:

  config
```nix
# TUXEDO InfinityBook Pro 14 - Gen10 - AMD
#
# NixOS configuration for TUXEDO InfinityBook Pro 14 Gen10 with AMD
# Enables TUXEDO-specific drivers and tools for hardware management

{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
    inputs.nixos-hardware.nixosModules.common-gpu-amd
    inputs.nixos-hardware.nixosModules.common-pc-laptop
    inputs.nixos-hardware.nixosModules.common-pc-laptop-ssd
    inputs.nixos-hardware.nixosModules.tuxedo-infinitybook-pro14-gen10-amd
  ];

  # https://github.com/NixOS/nixpkgs/pull/578782
  # Second fan detection on InfinityBook Pro AMD. Uses the package expression from the PR head.
  nixpkgs.overlays = [
    (final: _prev: {
      tuxedo-rs = final.callPackage (final.fetchurl {
        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/fcf0b1fb075276f7384a2abead5fb78a12781f30/pkgs/by-name/tu/tuxedo-rs/package.nix";
        hash = "sha256-UNbLZ8R8Z8uiMmQRwJe2XqP/EqcOUFGzZ17uAqF+5jg=";
      }) { };
    })
  ];

  # https://github.com/NixOS/nixpkgs/pull/577948#issuecomment-6401766211
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (
        kernelFinal: kernelPrev: {
          tuxedo-drivers = kernelPrev.tuxedo-drivers.overrideAttrs (_old: {
            version = "4.25.0";

            src = pkgs.fetchFromGitLab {
              group = "tuxedocomputers";
              owner = "development/packages";
              repo = "tuxedo-drivers";
              rev = "v4.25.0";
              hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
            };

            postInstall = ''
            substituteInPlace files/usr/lib/udev/rules.d/* \
              --replace-quiet "/bin/bash" "${pkgs.lib.getExe pkgs.bash}" \
              --replace-quiet "/bin/sh" "${pkgs.lib.getExe pkgs.bash}"

            install -Dm0644 \
              -t "$out/etc/udev/rules.d" \
              files/usr/lib/udev/rules.d/*
          '';
          });
        }
      );

  hardware = {
    tuxedo-drivers = {
      enable = true;
      settings = {
        charging-profile = "stationary";
        charging-priority = "performance";
      };
    };
    tuxedo-rs = {
      enable = true;
      tailor-gui.enable = true;
    };
  };
}
```
The nixos-hardware input is a flake input from: https://github.com/NixOS/nixos-hardware/
