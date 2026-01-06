From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 580.119.02 -> 590.48.01
Date: Tue, 06 Jan 2026 07:29:49 +0000
Message-ID: <472497.c3713500821@nixpkgs.nixlore.dev>
In-Reply-To: <472497@nixpkgs.nixlore.dev>
References: <472497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472497#issuecomment-3713500821
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm in fact trying to figure out how to go back to 575.
> 
> ```nix
> hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>     version = "575.64.05";
>     sha256_64bit = "sha256-hfK1D5EiYcGRegss9+H5dDr/0Aj9wPIJ9NVWP3dNUC0=";
>     sha256_aarch64 = "sha256-GRE9VEEosbY7TL4HPFoyo0Ac5jgBHsZg9sBKJ4BLhsA=";
>     openSha256 = "sha256-mcbMVEyRxNyRrohgwWNylu45vIqF+flKHnmt47R//KU=";
>     settingsSha256 = "sha256-o2zUnYFUQjHOcCrB0w/4L6xI1hVUXLAWgG2Y26BowBE=";
>     persistencedSha256 = "sha256-2g5z7Pu8u2EiAh5givP5Q1Y4zk4Cbb06W37rf768NFU=";
> };
> ```
> 
> Note that this will not be compatible with Linux 6.18, so you have to use the last compatible LTS kernel (6.12), which currently also is the default kernel on NixOS.

After upgrading I had to roll-back to driver ver 580.119.02, since it's looking to be the last driver ever to be made for my GTX 1080 GPU.
I'm fine with this for the time being, but how will I know when I can no longer upgrade to new kernel releases? Is there anything that could be done to patch an eventual incompatibility?
