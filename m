From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 14 Feb 2026 03:17:19 +0000
Message-ID: <489947.c3900576788@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3900576788
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the non-open stable driver 580.126.09?
It seems to have built fine for me without any patches. Maybe I'm missing something?

This builds with unstable nixpkgs.

```
  hardware.nvidia = {
    open = false;
    nvidiaSettings = true;

    powerManagement.enable = true;
    powerManagement.finegrained = true;

    modesetting.enable = true;
    dynamicBoost.enable = lib.mkForce true;
  };
```
Resulting in
```
NVIDIA-SMI 580.126.09             Driver Version: 580.126.09     CUDA Version: 13.0
```
```
uname -r
6.19.0-cachyos-lto
```
