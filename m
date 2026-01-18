From: "bVdCreations" <bVdCreations@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuxedo-drivers: incompatibility with unstable?
Date: Sun, 18 Jan 2026 13:20:03 +0000
Message-ID: <480391.c3765285626@nixpkgs.nixlore.dev>
In-Reply-To: <480391@nixpkgs.nixlore.dev>
References: <480391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480391#issuecomment-3765285626
X-GitHub-Login: bVdCreations
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.
This commit e1c11f9d3d63c3a18c7f3feb2c34c4b5243e1169 is what gives me problems

Error logs:
`error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-tuxedo-26.05.20260116.e4bae1b'
         whose name attribute is located at /nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-tuxedo-26.05.20260116.e4bae1b'
         at /nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/nixos/modules/system/activation/top-level.nix:69:7:
           68|       passAsFile = [ "extraDependencies" ];
           69|       buildCommand = systemBuilder;
             |       ^
           70|

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."systemd-udevd.service".text':

       … while evaluating definitions from `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.systemd-udevd.unitConfig':

       … while evaluating definitions from `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.systemd-udevd.restartTriggers':

       … while evaluating definitions from `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/nixos/modules/services/hardware/udev.nix':

       … while evaluating the option `environment.etc."udev/rules.d".source':

       … while evaluating the option `services.udev.packages':

       … while evaluating definitions from `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source/nixos/modules/hardware/tuxedo-drivers.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found a set: { charging-priority = «thunk»; charging-profile = «thunk»; fn-lock = «thunk»; }`
