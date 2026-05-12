From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Tue, 12 May 2026 07:40:01 +0000
Message-ID: <498612.c4428346528@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4428346528
X-GitHub-Login: alextzulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, the `version` and `sha256_64bit` from generic.nix:

`fetchurl {`
        `urls =`
          `if args ? url then`
           `[ args.url ]`
          `else`
            `[`
              `"https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"`
              `"https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"`
            `];`
        `sha256 = sha256_64bit;`

are from default.nix:

  `mkDriver = generic;`

  `legacy_580 = generic {`
    `version = "580.142";`
    `sha256_64bit = "sha256-IJFfzz/+icNVDPk7YKBKKFRTFQ2S4kaOGRGkNiBEdWM=";`

So the code from generic.nix, which looks like my override, simply gets the version and hash from `mkDriver`.

I've been using the override for months now, except with `config.boot.kernelPackages.nvidiaPackages.production.overrideAttrs` because I'm on NixOS 25.11 and the `production` driver is 580, and it works.

Since 580.142 happens to work with the latest kernel, I did the override with the same version `url = https://us.download.nvidia.com/XFree86/Linux-x86_64/580.142/NVIDIA-Linux-x86_64-580.142.run` and a random hash, and the error message showed me the real hash which is `sha256-IJFfzz/+icNVDPk7YKBKKFRTFQ2S4kaOGRGkNiBEdWM=`, the same as the one in default.nix. 

But that wasn't what I was asking. When you say "Separated Proprietary Kernel Modules", what are they separated from?

On NixOS the .run file is downloaded and built locally. Other distros have separate kernel module and libraries packages, with the kernel modules having the kernel interface already compiled for supported kernels.

Is this what you mean by "Separated Proprietary Kernel Modules"?

But, since the proprietary modules and libraries are provided by nvidia in the .run file, then the build process for both must use the .run file, whether it happens locally or on Hydra, so I'm hoping that the override will still work.
