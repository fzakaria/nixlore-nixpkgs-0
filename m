From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: swapon cannot find mkswap
Date: Wed, 15 Jul 2026 17:18:25 +0000
Message-ID: <450749.c4983398608@nixpkgs.nixlore.dev>
In-Reply-To: <450749@nixpkgs.nixlore.dev>
References: <450749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450749#issuecomment-4983398608
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see why from the log "Creating swap file using dd and mkswap",the swapfile was created via old path "dd and mkswap", so https://github.com/NixOS/nixpkgs/pull/447030 should not do anything wrong. One can set 
```
        disabledModules = [
             "config/swap.nix"
        ];

      imports = [ "${old swap modules}" ];
```
To prove https://github.com/NixOS/nixpkgs/pull/447030 did the wrong thing.

I use both disko and btrfs swap for my vps configuration, the following configuration works for me
```
  disko = {
    memSize = 4096;
    enableConfig = true;
    bootImage = {
      # efi only keep grub.efi such that it can be small
      espSize = "4M";
      efiSysMountPoint = "/boot/efi";
      imageSize = "2560M";
      primaryContent = {
        type = "btrfs";
        extraArgs = [ "-f" ];
        subvolumes = {
          "/" = {
            mountOptions = [ "noatime" ];
            mountpoint = "/.btrfs_root";
          };
          "/@" = {
            mountOptions = [
              "compress=zstd"
              "noatime"
            ];
            mountpoint = "/";
          };
          "/@var" = {
            mountOptions = [
              "compress=zstd"
              "noatime"
            ];
            mountpoint = "/var";
          };
          "/@home" = {
            mountOptions = [
              "compress=zstd"
              "noatime"
            ];
            mountpoint = "/home";
          };
          "/@swap" = {
            mountpoint = "/swap";
          };
        };
      };
    };
  };

  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 1024;
    }
  ];
```
