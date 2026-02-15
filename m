From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sun, 15 Feb 2026 21:43:24 +0000
Message-ID: <490123.c3905236889@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#issuecomment-3905236889
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto this worked for me as well. 

For anyone else

flake.nix
```
    nixpkgs-nvidia.url = "github:NixOS/nixpkgs/ab9ad415916a0fb89d1f539a9291d9737e95148e";
```

And you're configuration.nix that sets up nvidia. 

```
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = true;
    nvidiaPersistenced = false; # Allow D3cold for battery
    open = true;
    nvidiaSettings = true;
    # Use nixpkgs with kernel 6.19 fix (PR #490123) for NVIDIA driver build
    package =
      let
        nvidia-fixed-pkgs = import inputs.nixpkgs-nvidia {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
        fixedKernelPackages = nvidia-fixed-pkgs.linuxKernel.packagesFor config.boot.kernelPackages.kernel;
      in
      fixedKernelPackages.nvidiaPackages.beta;
  };

```
