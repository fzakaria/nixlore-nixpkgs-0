From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Mon, 13 Oct 2025 13:39:51 +0000
Message-ID: <440671.c3397584829@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3397584829
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to test it with some dev boards:

I have an `XIAO BLE` attached and I am able to:
```
$ nrfutil device list
E2DFC02BCC78559D
Product         USB-DEV
Ports           /dev/ttyACM0
Traits          serialPorts, usb

Supported devices found: 1
```
same for nRF5340-DK:
```
$ nrfutil device list
960124724
Product         J-Link
Board version   PCA10095
Ports           /dev/ttyACM0, vcom: 0
                /dev/ttyACM1, vcom: 1
                /dev/ttyACM2, vcom: 2
Traits          serialPorts, seggerUsb, usb, devkit, jlink

Supported devices found: 1
```

And I can build and flash zephyr applications via `west`:
```
$ west build -b nrf5340dk/nrf5340/cpuapp samples/hello_world
...
$ west flash
-- west flash: rebuilding
ninja: no work to do.
-- west flash: using runner nrfutil
-- runners.nrfutil: reset after flashing requested
Using board 000960124724
-- runners.nrfutil: Flashing file: /home/mhuber/MINE/PROJECT_zephyr/zephyr-rail/zephyr/build/zephyr/zephyr.hex
-- runners.nrfutil: Connecting to probe
-- runners.nrfutil: Erasing address ranges touched by firmware
-- runners.nrfutil: Programming image
-- runners.nrfutil: Verifying image
-- runners.nrfutil: Reset
-- runners.nrfutil: Board(s) with serial number(s) 960124724 flashed successfully.
```

## Tested via a flake that used the following:

```
{
  description = "My Rail to take macro photos";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    pr440671.url = "github:h7x4/nixpkgs/pkgs-nrfutil-package-all-installables";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }@inputs:
    (flake-utils.lib.eachDefaultSystem (
      system:
      let
        # allow unfree in nixpkgs
        pkgs =
          let
            config = {
              allowUnfreePredicate =
                pkg:
                builtins.elem (lib.getName pkg) [
                  "segger-jlink"
                  "nrfutil"
                  "nrfutil-device"
                  "nrfutil-trace"
                  "nrfutil-ble-sniffer"
                  "nrfutil-completion"
                  "nrfutil-mcu-manager"
                  "nrfutil-npm"
                  "nrfutil-nrf5sdk-tools"
                  "nrfutil-sdk-manager"
                  "nrfutil-suit"
                  "nrfutil-toolchain-manager"
                ];
              segger-jlink.acceptLicense = true;
              permittedInsecurePackages = [
                "segger-jlink-qt4-824"
              ];
            };
          in
          import nixpkgs {
            inherit config system;
            overlays = [
              (_: _: {
                nrfutil =
                  (import inputs.pr440671 {
                    inherit config system;
                  }).nrfutil.withExtensions
                    [
                      "nrfutil-device"
                      "nrfutil-trace"
                      "nrfutil-ble-sniffer"
                      "nrfutil-completion"
                      "nrfutil-mcu-manager"
                      "nrfutil-npm"
                      "nrfutil-nrf5sdk-tools"
                      "nrfutil-sdk-manager"
                      "nrfutil-suit"
                      "nrfutil-toolchain-manager"
                    ];
              })
            ];
          };
...
```
