From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 15 Feb 2026 21:14:03 +0000
Message-ID: <489947.c3905197279@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3905197279
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this with the patch, for me it works for both the open and the closed version
```nix
hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    package =
        let
            base = config.boot.kernelPackages.nvidiaPackages.mkDriver {
                version = "590.48.01";
                sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
                openSha256 = "sha256-hECHfguzwduEfPo5pCDjWE/MjtRDhINVr4b1awFdP44=";
                settingsSha256 = "sha256-4SfCWp3swUp+x+4cuIZ7SA5H7/NoizqgPJ6S9fm90fA=";
                persistencedSha256 = "";
            };
            cachyos-nvidia-patch = pkgs.fetchpatch {
                url = "https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/master/nvidia/nvidia-utils/kernel-6.19.patch";
                sha256 = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
            };

            # Patch the appropriate driver based on config.hardware.nvidia.open
            driverAttr = if config.hardware.nvidia.open then "open" else "bin";
        in
        base
        // {
            ${driverAttr} = base.${driverAttr}.overrideAttrs (oldAttrs: {
                patches = (oldAttrs.patches or [ ]) ++ [ cachyos-nvidia-patch ];
            });
        };

    open = true;
};
```

Ty cmspam for the patch
