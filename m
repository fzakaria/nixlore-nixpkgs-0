From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Sun, 02 Aug 2026 09:40:49 +0000
Message-ID: <443520.c5156920128@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-5156920128
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was _finally_ able to get this to work with my AX900 Wireless USB WiFi adapter but it took some absurd effort.

- Added this PR as an input and overwrote the module version to the latest commit
- I had to patch the `aic8800_fdrv` module in two different places to add detection of my device's vendorID/productID pair which apparently change to a non-compatible pair once the firmware is loaded to it by the `aic_load_fw` module
	- the driver source code mixes up tabs and spaces _and_ line ending types :sob: 
- I had to add a udev rule to call `usb_modeswitch` on the device as soon as it establishes itself as a storage device to switch it over to wifi dongle mode
	- I had to add `sleep 2` in front of this too otherwise the modeswitching would race with and beat the mass storage driver initialization, stranding the dongle. I _thought_ there was supposed to be a way to make a usb_modeswitch_dispatch handle this well automatically, but it kept having the same behavior, so I went back to `sleep 2 && usb_modeswitch`.

Here's what I ended up with for those curious: [nixos/hardware/aic8800.nix](https://github.com/bvngee/nixconf/blob/main/nixos/hardware/aic8800.nix)

```nix
{ pkgs, inputs, config, ... }:
let
  aic8800-firmware = (pkgs.callPackage
    "${inputs.nixpkgs-aic8800}/pkgs/by-name/ai/aic8800-firmware/package.nix"
    { }).overrideAttrs {
    version = "4.0+git20250410.b99ca8b6-5-0deepin1";
    src = pkgs.fetchFromGitHub {
      owner = "deepin-community";
      repo = "aic8800";
      rev = "4.0+git20250410.b99ca8b6-5-0deepin1";
      hash = "sha256-KckJo0883cc2SRhuJYEU5CZ3ffR6G67z54G2LuuvIz4=";
    };
  };

  # This ridiculous patch adds detection for my specific device. For some reason,
  # once it's modeswitched into WiFi dongle mode and firmware downloaded, it pops up with very
  # non-standard USB VendorID and ProductID specific to Tenda, which this driver
  # doesn't have by default.
  aic8800-usb = (config.boot.kernelPackages.callPackage
    "${inputs.nixpkgs-aic8800}/pkgs/os-specific/linux/aic8800/default.nix"
    { aic8800-firmware = aic8800-firmware; }
  ).usb.overrideAttrs {
    patches = [
      (builtins.toFile "patch_enable_2604_001f.txt" ''
        diff --git a/src/USB/aic8800/aic8800_fdrv/aicwf_usb.c b/src/USB/aic8800/aic8800_fdrv/aicwf_usb.c
        index 014886c..b9143e8 100644
        --- a/src/USB/aic8800/aic8800_fdrv/aicwf_usb.c
        +++ b/src/USB/aic8800/aic8800_fdrv/aicwf_usb.c
        @@ -2374,7 +2374,10 @@ static int aicwf_usb_chipmatch(struct aic_usb_dev *usb_dev, u16_l vid, u16_l pid
                 }
                 AICWFDBG(LOGINFO, "%s USE AIC8800D89X2\r\n", __func__);
                 return 0;
        -    }else{
        +    }else if(pid == 0x001f) {
        +	usb_dev->chipid = PRODUCT_ID_AIC8800D81;
        +	return 0;
        +    } else {
         		return -1;
         	}
         }
        @@ -2636,6 +2639,7 @@ static struct usb_device_id aicwf_usb_id_table[] = {
             {USB_DEVICE_AND_INTERFACE_INFO(USB_VENDOR_ID_AIC_V2, USB_PRODUCT_ID_AIC8800D81X2, 0xff, 0xff, 0xff)},
             {USB_DEVICE(USB_VENDOR_ID_AIC_V2, USB_PRODUCT_ID_AIC8800D89X2)},
         #endif
        +    {USB_DEVICE_AND_INTERFACE_INFO(0x2604, 0x001f, 0xff, 0xff, 0xff)},
             {}
         };
         
      '')
    ];
  };
in
{
  boot.extraModulePackages = [
    aic8800-usb
  ];
  boot.kernelModules = [
    "aic8800_fdrv"
    "aic_load_fw"
    # "aic_btusb"
  ];
  hardware.firmware = [
    aic8800-firmware
  ];

  # Make the dongle immediately modeswitch into WiFi dongle mode when plugged in.
  services.udev.extraRules = ''
    # Tenda AX9000 Wirelss USB Adapter - Perform USB modeswitch from mass storage device to aic8800 kernel driver
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="a69c", ATTR{idProduct}=="5723", RUN+="${pkgs.bash}/bin/bash -c 'sleep 2 && ${pkgs.usb-modeswitch}/bin/usb_modeswitch -KQ -v a69c -p 5723'"

    # ATTR{idVendor}=="a69c", ATTR{idProduct}=="5723", RUN+="$ {pkgsUnstable.usb-modeswitch}/lib/udev/usb_modeswitch '/%k'"
  '';
  # Couldn't figure this shit out (went back to `sleep 2`):
  # # Requires usb-modeswitch-data, added in hardware/usb.nix
  # environment.etc."usb_modeswitch.d/a69c:5723".text = ''
  #   DefaultVendor=0xa69c
  #   DefaultProduct=0x5723
  #   StandardEject=1
  # '';
}
```
