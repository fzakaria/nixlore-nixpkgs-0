From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xpad-noone: install module through modules_install
Date: Thu, 22 Oct 2026 17:31:30 +0000
Message-ID: <576469.c6347068171@nixpkgs.nixlore.dev>
In-Reply-To: <576469@nixpkgs.nixlore.dev>
References: <576469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576469#issuecomment-6347068171
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using it with `hardware.xone.enable`, just have not actually used that controller in a while. 
Looking at that option, it seems to load more than just kernel module:

```nix
config = lib.mkIf cfg.enable {
    boot = {
      blacklistedKernelModules = [
        "xpad"
        "mt76x2u"
      ];
      extraModulePackages = with config.boot.kernelPackages; [ xone ];
    };
    hardware.firmware = [ pkgs.xone-dongle-firmware ];
    hardware.xpad-noone.enable = lib.mkDefault true;
  };
```
I only needed the xbox one controller support, including the dongle. Not sure if for my case I even need the xpad-noone module.
But it's good to have it build correctly anyway. Thank you :)
