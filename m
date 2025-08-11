From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Mon, 11 Aug 2025 20:07:37 +0000
Message-ID: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say I encounter this instruction for `config.txt` on the internet:

```txt
dtparam=spi=on
```

Is there an equivalent for `hardware.deviceTree`? Similarly, I encountered the following `config.txt` instruction:

```txt
dtoverlay=i2c-rtc,ds1307
```

And if I understand correctly it seems that `dtoverlay=i2c-rtc` can be applied on NixOS using:

```nix
  hardware.deviceTree = {
    enable = true;
    overlays = [
      {
        name = "i2c-rtc";
        dtboFile = "${pkgs.device-tree_rpi.overlays}/i2c-rtc.dtbo";
      }
    ];
  };
```

But what about that `ds1307` parameter (I hope I'm using the right terminology)?

Help on the docs / implementation will be appreciated. ccing people I think are well informed with this:

@qbisi @dvdjv @dramforever

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432917
