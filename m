From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Thu, 29 Jan 2026 14:36:51 +0000
Message-ID: <432917.c3818088848@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3818088848
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if someone is interested, i was able to use the rtc-ds3231 using this config of nixos-hardware device-overlays (maybe the fkms-3d part can be ignored):

This is
```
  hardware = {
    raspberry-pi."4".apply-overlays-dtmerge.enable = true;
    deviceTree = {
      enable = true;
      filter = lib.mkForce "*rpi-4-*.dtb";
      overlays = [
        {
          name = "i2c-rtc-overlay";
          dtsText = ''
            /dts-v1/;
            /plugin/;

            / {
              compatible = "brcm,bcm2711";

              fragment@0 {
                target = <&i2c1>;
                __overlay__ {
                  #address-cells = <1>;
                  #size-cells = <0>;

                  ds3231@68 {
                    compatible = "maxim,ds3231";
                    reg = <0x68>;
                  };
                };
              };
            };
          '';
        }
      ];
    };
  };
  boot = {
    initrd.kernelModules = [
      "vc4"
      "bcm2835_dma"
      "i2c_bcm2835"
    ];
    kernelModules = [
      "rtc-ds1307" # necessary module for i2c-rtc-overlay
    ];
  };

  hardware.raspberry-pi."4" = {
    i2c0.enable = true;
    i2c1.enable = true;
    fkms-3d = {
      enable = true;
      cma = 512;
    };
  };

```
