From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: 5.3.0 -> 5.4.0
Date: Thu, 10 Sep 2026 15:37:23 +0000
Message-ID: <561230.c5621307730@nixpkgs.nixlore.dev>
In-Reply-To: <561230@nixpkgs.nixlore.dev>
References: <561230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561230#issuecomment-5621307730
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same VM recipe as on the 5.3.0 bump, against this branch:

```nix
{ ... }:
{
  nixpkgs.config.allowUnfree = true;

  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.nordvpn.enable = true;
  networking.firewall.checkReversePath = "loose";

  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" "nordvpn" ];
    password = "alice";
  };

  virtualisation.vmVariant.virtualisation.memorySize = 4096;

  system.stateVersion = "26.05";
}
