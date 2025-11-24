From: "dozed-dev" <dozed-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi armv7l (for Raspberry Pi 2)
Date: Mon, 24 Nov 2025 11:35:48 +0000
Message-ID: <464515.c3570347434@nixpkgs.nixlore.dev>
In-Reply-To: <464515@nixpkgs.nixlore.dev>
References: <464515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464515#issuecomment-3570347434
X-GitHub-Login: dozed-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: this flake builds successfully in 10 minutes.

However, if I do not set `allowImportFromDerivation` to `true`, `linuxManualConfig` doesn't read `configfile` at all, and it doesn't even matter what is passed there. And the build fails with this error: `modDirVersion 6.12.47-v7 specified in the Nix expression is wrong, it should be: 6.12.47`.
When I set it to `6.12.47`, the build throws a very similar error to the nixpkgs rpi kernel: `> i2c-designware-master.c:(.text+0x6c4): undefined reference to '__aeabi_uldivmod'`.

With `allowImportFromDerivation`, it builds with `-v7` in version string. And in [linux-rpi.nix](https://github.com/NixOS/nixpkgs/blob/95dd0cbfeef1e506fb58f7cc35f60894bc297a4a/pkgs/os-specific/linux/kernel/linux-rpi.nix#L62) there are some fixes for `-v7` string, and with the very similar errors, maybe the nixpkgs rpi kernel also doesn't see the specified defconfig?
If so, this also may be impacting other RPi boards.

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages."${system}";
    crossPkgs = pkgs.pkgsCross.armv7l-hf-multiplatform;
  in
  {
    packages.${system}.default = crossPkgs.linuxManualConfig rec {
      version = "6.12.47-v7";
      src = pkgs.fetchFromGitHub {
        owner = "raspberrypi";
        repo = "linux";
        rev = "stable_20250916";
        sha256 = "sha256-HG8Oc04V2t54l0SOn4gKmNJWQUrZfjWusgKcWvx74H0=";
      };

      configfile = "${src}/arch/arm/configs/bcm2709_defconfig";
      allowImportFromDerivation = true;

      extraMakeFlags = [
        "ARCH=arm"
        "CROSS_COMPILE=armv7l-unknown-linux-gnueabihf-"
      ];
    };
  };
}
```
