From: "tajo48" <tajo48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Issue connecting WF1000MX6 to nixos running pipewire
Date: Mon, 30 Mar 2026 08:24:08 +0000
Message-ID: <504925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504925
X-GitHub-Login: tajo48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### NixOs unstable

My current config:
```nix
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        # Shows battery charge of connected devices on supported
        # Bluetooth adapters. Defaults to 'false'.
        Experimental = true;
        # When enabled other devices can connect faster to us, however
        # the tradeoff is increased power consumption. Defaults to
        # 'false'.
        FastConnectable = true;
      };
      Policy = {
        # Enable all controllers when they are found. This includes
        # adapters present on start as well as adapters that are plugged
        # in later on. Defaults to 'true'.
        AutoEnable = true;
      };
    };
  };



  services.pulseaudio.enable = lib.mkForce false;
  services.pipewire = lib.mkForce {
    enable = true;
    audio.enable = true;
    pulse.enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    wireplumber.enable = true;
    jack.enable = true;
  };

  security.rtkit.enable = true;
```


I have tried adding, deleting, and combining:
```nix
  hardware.bluetooth.settings = {
    General = {
      Enable = "Source,Sink,Media,Socket";
    };
  };
```

```nix
boot.kernelModules = [ "btintel" ];
```

```
    wireplumber = {
      enable = true;

      extraConfig = {
        "10-bluez" = {
          "monitor.bluez.properties" = {
            "bluez5.roles" = [
              "a2dp_sink"
              "a2dp_source"
              "hsp_hs"
              "hsp_ag"
              "hfp_hf"
              "hfp_ag"
            ];
            "bluez5.codecs" = [
              "sbc"
              "sbc_xq"
            ];
            "bluez5.enable-sbc-xq" = true;
            "bluez5.hfphsp-backend" = "native";
          };
        };
      };
    };
```


And the issue still presist
```
mar 30 10:13:42 nixos bluetoothd[1300]: profiles/audio/bap.c:bap_adapter_probe() BAP requires ISO Socket which is not enabled
mar 30 10:13:42 nixos bluetoothd[1300]: bap: Operation not supported (95)
mar 30 10:13:42 nixos bluetoothd[1300]: Adv Monitor Manager created with supported features:0x00000000, enabled features:0x00000000, max number of supported monitors:32, max number of supported patterns:16
mar 30 10:13:51 nixos bluetoothd[1300]: src/service.c:btd_service_connect() a2dp-sink profile connect failed for 58:18:62:64:DF:83: Protocol not available
mar 30 10:13:56 nixos bluetoothd[1300]: profiles/input/device.c:control_connect_cb() connect to 58:18:62:64:DF:83: Host is down (112)
mar 30 10:14:16 nixos bluetoothd[1300]: src/service.c:btd_service_connect() a2dp-sink profile connect failed for 58:18:62:64:DF:83: Protocol not available
mar 30 10:14:51 nixos bluetoothd[1300]: src/service.c:btd_service_connect() a2dp-sink profile connect failed for 58:18:62:64:DF:83: Protocol not available
```
### Also important to note: the issue only happens when I disable GNOME and use Niri or any other tiling window manager, since GNOME preconfigures it. The answer could lie in GNOME’s approach to this, but for now I’ve tried searching many times and failed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504925
