From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing panel icons
Date: Thu, 18 Dec 2025 08:37:54 +0000
Message-ID: <470057.c3669070674@nixpkgs.nixlore.dev>
In-Reply-To: <470057@nixpkgs.nixlore.dev>
References: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057#issuecomment-3669070674
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about the late reply. Could you please share a minimal NixOS configuration that could reproduce this?

Yup, this seems to reproduce the issue for me.
```nix
{
  lib,
  modulesPath,
  pkgs,
  ...
}: {
  imports = [
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-base.nix")
  ];

  isoImage.edition = lib.mkDefault "cosmic";

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;

  environment.systemPackages = [
    pkgs.polychromatic
  ];
}

```
