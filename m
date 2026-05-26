From: "cvandesande" <cvandesande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Tue, 26 May 2026 11:17:55 +0000
Message-ID: <524389.c4543771148@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4543771148
X-GitHub-Login: cvandesande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clearly a race condition, and challenging to reproduce reliably. For now I'm testing a theory: Run a udevadm trigger and settle before starting the mkswap service.
```
{ pkgs, ... }:

let
  mapperDevice = "/dev/mapper/dev-disk-byx2dpartlabel-diskx2dmainx2dswap";
in
{
  # Temporary validation for nixos/swapDevices.randomEncryption:
  # mkswap writes the swap signature after the dm-crypt mapper is created, but
  # udev sometimes keeps the mapper at SYSTEMD_READY=0. Re-trigger probing
  # before the generated .swap unit is allowed to start.
  systemd.services.mkswap-dev-disk-byx2dpartlabel-diskx2dmainx2dswap.serviceConfig.ExecStartPost = [
    "${pkgs.systemd}/bin/udevadm trigger --action=change ${mapperDevice}"
    "${pkgs.systemd}/bin/udevadm settle"
  ];
}
```
