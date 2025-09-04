From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-persistenced
Date: Thu, 04 Sep 2025 19:12:07 +0000
Message-ID: <437066.c3255218751@nixpkgs.nixlore.dev>
In-Reply-To: <437066@nixpkgs.nixlore.dev>
References: <437066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437066#issuecomment-3255218751
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rolled forward from nixos-unstable to master but I'm still getting the same build failure when setting the nvidia package like this:
```
nvidiaPackage = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "580.65.06";
        sha256_64bit = "sha256-BLEIZ69YXnZc+/3POe1fS9ESN1vrqwFy6qGHxqpQJP8=";
        sha256_aarch64 = "sha256-4CrNwNINSlQapQJr/dsbm0/GvGSuOwT/nLnIknAM+cQ=";
        openSha256 = "sha256-BKe6LQ1ZSrHUOSoV6UCksUE0+TIa0WcCHZv4lagfIgA=";
        settingsSha256 = "sha256-9PWmj9qG/Ms8Ol5vLQD3Dlhuw4iaFtVHNC0hSyMCU24=";
        persistencedSha256 = "sha256-ETRfj2/kPbKYX1NzE0dGr/ulMuzbICIpceXdCRDkAxA=";
      };
...
      hardware.nvidia = {
        forceFullCompositionPipeline = true;
        modesetting.enable = true;
        powerManagement.enable = true;
        open = true;
        nvidiaSettings = false;
        nvidiaPersistenced = true;
        package = nvidiaPackage;
      };
```

Edit: Its possible that this error still exists for me due to my kernel choice from a third  party flake. I'll look in to that.
