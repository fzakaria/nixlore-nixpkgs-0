From: "jrddunbr" <jrddunbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualization/ec2: add IPv6 IMDS fetch capability
Date: Sun, 04 Jan 2026 16:58:23 +0000
Message-ID: <476897.c3708248800@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897#issuecomment-3708248800
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some sample NixOS config that I'm using:
```nix
{ config, pkgs, modulesPath, ... }:

{
  imports = [ "${modulesPath}/virtualisation/amazon-image.nix" ];

  swapDevices = [ {
    device = "/swapfile";
    size = 4*1024; # 4GB
  } ];

  networking.hostName = "jump";

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.jared = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "<ssh key here>"
    ];
  };

  security.sudo.wheelNeedsPassword = false;

  environment.systemPackages = with pkgs; [
    vim wget htop git tcpdump dnsutils
  ];

  system.stateVersion = "25.11";
}
```
I added swap because I'm using a tiny EC2 t2.micro (AWS Free Tier) or t3a.micro instance with not enough RAM to do a `nixos-rebuild switch`, but if you have a large instance (>4GB RAM) you won't need that. It's a bit of a chicken and egg problem because if you don't have a script that sets up swap before the config is applied, the instance never applies the NixOS configuration successfully - but that's a separate issue for a separate PR since it can be mitigated by using a script in place of the NixOS configuration.
