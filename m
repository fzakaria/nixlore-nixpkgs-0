From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuxedo-drivers: tuxedo-drivers.pkg missing
Date: Sun, 16 Nov 2025 18:14:03 +0000
Message-ID: <462043.c3539083453@nixpkgs.nixlore.dev>
In-Reply-To: <462043@nixpkgs.nixlore.dev>
References: <462043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462043#issuecomment-3539083453
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, it would probably be best to name the option as it was originally written out: `package`

On the other side I'm currently unsure how this could be done, as the driver package has to be bundled to a specific kernel version. 
1. Overriding `tuxedo-drivers` in `config.boot.extraModulePackages = [ tuxedo-drivers ];` would break if the package is compiled for the wrong kernel version.
2. Overrding the _version_ in `config.boot.kernelPackages.tuxedo-drivers` with `overrideAttrs` might not work because it does not override `config.boot.kernelPackages.tuxedo-drivers` itself. Assigning it itself creates a dependency recusion.

Therefore, both approaches require users to select the appropriate tuxedo package on their own. At the latest when you install the driver, the kernel should reject it. 
I took a look at the NVidia options (e.g. `config.hardware.nvidia.package`) and they do not even check, whether this is from `types.package`. But they are doing my first idea (personally prefer this approach too).

If this is the goal and you are allowed to provide any random nix variable, this should be an easy PR.
