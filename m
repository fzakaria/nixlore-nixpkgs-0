From: "pho3nixf1re" <pho3nixf1re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Sat, 17 Jan 2026 18:17:03 +0000
Message-ID: <471331.c3764178453@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3764178453
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot figure out how to create an overlay that forces my local (latest unstable 26.05) to work with the various fixes here and in the PR. I keep getting the following errors when applying them. It would be helpful if there could be a snippet or patch note in the PR that helps apply an overlay (or even outright replace the package).

```
error: Cannot build '/nix/store/zj495qhf7hz7h38kgl0q9ix0dr831m05-xow_dongle-firmware-0-unstable-2025-12-18.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/y642rqm32pm5gmad1ajawk3vplrszp5y-xow_dongle-firmware-0-unstable-2025-12-18
       Last 2 log lines:
       > Running phase: unpackPhase
       > /nix/store/wx5ivjgmzwl9222fpdy5h0c1ysa9cldn-stdenv-linux/setup: line 1756: $'\r': command not found
       For full logs, run:
         nix log /nix/store/zj495qhf7hz7h38kgl0q9ix0dr831m05-xow_dongle-firmware-0-unstable-2025-12-18.drv
```

```
nixpkgs.overlays = [
    (final: prev: {
      # Apply PR #473136 (xone 0.5.0 -> 0.5.2) until merged
      linuxPackages = prev.linuxPackages.extend (
        lpFinal: lpPrev: {
          xone = lpPrev.xone.overrideAttrs (old: rec {
            version = "0.5.2";
            src = final.fetchFromGitHub {
              owner = "dlundqvist";
              repo = "xone";
              tag = "v${version}";
              hash = "sha256-70P2ePwdjGpquZCqhGRGghpRdIgQxLMSED/HKyW2zbw=";
            };
          });
        }
      );
      xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (old: {
        version = "0-unstable-2025-12-18";

        srcs = [
          (prev.fetchurl {
            url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/03/2ea9591b-f751-442c-80ce-8f4692cdc67b_6b555a3a288153cf04aec6e03cba360afe2fce34.cab";
            hash = "sha256-2Jpy6NwQt8TxbVyIf+f1TDTCIAWsHzYHBNXZRiJY7zI=";
          })
          (prev.fetchurl {
            url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
            hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
          })
          (prev.fetchurl {
            url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/06/1dbd7cb4-53bc-4857-a5b0-5955c8acaf71_9081931e7d664429a93ffda0db41b7545b7ac257.cab";
            hash = "sha256-kN2R+2dGDTh0B/2BCcDn0PGPS2Wb4PYtuFihhJ6tLuA=";
          })
          (prev.fetchurl {
            url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/08/aeff215c-3bc4-4d36-a3ea-e14bfa8fa9d2_e58550c4f74a27e51e5cb6868b10ff633fa77164.cab";
            hash = "sha256-Wo+62VIeWMxpeoc0cgykl2cwmAItYdkaiL5DMALM2PI=";
          })
        ];

        unpackPhase = ''
          srcs=($srcs)
          cabextract -F FW_ACC_00U.bin ''${srcs[0]}
          mv FW_ACC_00U.bin xone_dongle_02e6.bin
          cabextract -F FW_ACC_00U.bin ''${srcs[1]}
          mv FW_ACC_00U.bin xone_dongle_02fe.bin
          cabextract -F FW_ACC_CL.bin ''${srcs[2]}
          mv FW_ACC_CL.bin xone_dongle_02f9.bin
          cabextract -F FW_ACC_BR.bin ''${srcs[3]}
          mv FW_ACC_BR.bin xone_dongle_091e.bin
        '';

        installPhase = ''
          mkdir -p $out/lib/firmware/
          cp xone_dongle_*.bin $out/lib/firmware/
        '';
      });
    })
  ];
```
