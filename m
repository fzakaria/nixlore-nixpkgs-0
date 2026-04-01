From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Wed, 01 Apr 2026 20:45:43 +0000
Message-ID: <501771.c4172865320@nixpkgs.nixlore.dev>
In-Reply-To: <501771@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#issuecomment-4172865320
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as @mrworf has commited an upstream patch for this:
https://github.com/torvalds/linux/commit/435ed8045aa6fb8d7dbef16b618d5341d88aa6e3

If you don't want to wait for this patch, here is how I fixed it for me:
```nix
{
  pkgs,
  config,
  lib,
  ...
}:

let
  inherit (config.boot) kernelPackages;
  module = "sound/usb";
  snd-usb-audio = kernelPackages.stdenv.mkDerivation {
    pname = baseNameOf module;
    inherit (kernelPackages.kernel) version src;

    patches = [
      (pkgs.fetchpatch {
        url = "https://github.com/torvalds/linux/commit/435ed8045aa6fb8d7dbef16b618d5341d88aa6e3.patch";
        hash = "sha256-T1eMOoVHXFt9uS7QYR116NfIi7ev64PVC2qrdLvWts8=";
      })
    ];

    nativeBuildInputs = kernelPackages.kernel.moduleBuildDependencies;

    enableParallelBuilding = true;

    makeFlags = kernelPackages.kernelModuleMakeFlags ++ [
      "INSTALL_MOD_PATH=$(out)"
      "INSTALL_MOD_DIR=kernel/${module}"
      "M=$(PWD)/${module}"
    ];

    buildFlags = [ "modules" ];

    installFlags = [ "modules_install" ];
  };
in
{
  boot.extraModulePackages = [
    (lib.hiPrio snd-usb-audio)
  ];
}
```
