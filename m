From: "BackflipPenguin" <BackflipPenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: proton fails to start
Date: Sat, 06 Dec 2025 22:16:16 +0000
Message-ID: <468504.c3621290128@nixpkgs.nixlore.dev>
In-Reply-To: <468504@nixpkgs.nixlore.dev>
References: <468504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468504#issuecomment-3621290128
X-GitHub-Login: BackflipPenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    powerManagement.enable = true;

    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "580.95.05";
        sha256_64bit = "sha256-hJ7w746EK5gGss3p8RwTA9VPGpp2lGfk5dlhsv4Rgqc=";
        sha256_aarch64 = "sha256-zLRCbpiik2fGDa+d80wqV3ZV1U1b4lRjzNQJsLLlICk=";
        openSha256 = "sha256-RFwDGQOi9jVngVONCOB5m/IYKZIeGEle7h0+0yGnBEI=";
        settingsSha256 = "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14=";
        persistencedSha256 = "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg=";
    };
  };

  hardware.opengl = {
    enable = true;
    driSupport32Bit = true;
  };
```

I have the nvidia driver pinned at version 580.95 because newer versions have a bug that limits the resolution.
https://github.com/NVIDIA/open-gpu-kernel-modules/issues/960
