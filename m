From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth headphones do not play audio
Date: Sat, 19 Jul 2025 09:48:09 +0000
Message-ID: <426467.c3092223618@nixpkgs.nixlore.dev>
In-Reply-To: <426467@nixpkgs.nixlore.dev>
References: <426467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426467#issuecomment-3092223618
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bluez` got updated in-between but trying to override it back to the older version:
```nix
  hardware.bluetooth = {
    enable = true;
    package = (pkgs.bluez.overrideAttrs (old: rec {
      version = "5.80";
      src = pkgs.fetchurl {
        url = "mirror://kernel/linux/bluetooth/bluez-${version}.tar.xz";
        hash = "sha256-pNC8oymWkfBtW9l3O4VGOCBKUaUCbEKwrX8cbPFrRZo=";
      };
    }));
    powerOnBoot = false;
    settings = {
      General = {
        Experimental = true;
        KernelExperimental = true;
      };
    };
  };
```

did not make it work again. Also tried to switch kernel to 6.6; did not do anything either, though on other distros apparently people had issues with 6.15.5 breaking bluetooth so checked just in case.
